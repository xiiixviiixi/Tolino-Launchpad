.class public abstract Lde/telekom/epub/ui/activities/BasicViewerActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;
.implements Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;
.implements Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;
.implements Lde/telekom/epub/search/ControllerSearch$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationAsyncTask;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationClickListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;,
        Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;
    }
.end annotation


# static fields
.field private static final ACTION_SLEEP_MODE_START_TAG:Ljava/lang/String; = "ACTION_SLEEP_MODE_START"

.field public static final ALLOW_TO_SHOW_RECOMMENDATION:Ljava/lang/String; = "de.telekom.epub.ui.activities.basicvieweractivity.allowToShowRecommendation"

.field public static IS_READING_MODE:Z = false

.field private static final LOG_TAG:Ljava/lang/String;

.field protected static final MIN_FLING_DISTANCE_PIXEL:I

.field protected static final MIN_GESTURE_DISTANCE_PIXEL:I

.field public static final READER_TYPE_EPUB:I

.field public static final READER_TYPE_PDF:I

.field public static final READER_TYPE_TXT:I

.field public static final SHOULD_SHOW_FONT_DIALOG:Ljava/lang/String; = "de.telekom.epub.ui.activities.basicvieweractivity.shouldShowFontDialog"

.field protected static final TAP_MAX_MOVE_DISTANCE_PIXEL:I

.field private static final TRUNCATE_MAX_LENGTH:I = 0x19

.field protected static canvas:Landroid/graphics/Canvas;

.field protected static screenshot:Landroid/graphics/Bitmap;


# instance fields
.field private bookRecommendations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation
.end field

.field public cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

.field private chapterBarButtonNext:Landroid/view/View;

.field private chapterBarButtonPrevious:Landroid/view/View;

.field private chapterBarDescription:Landroid/view/ViewGroup;

.field protected closingDueToAdobeDrmError:Z

.field protected closingDueToLCPCareError:Z

.field protected closingDueToRmsdkErrorCode:Z

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field protected contentListArea:Landroid/widget/RelativeLayout;

.field private contentListAreaTitle:Landroid/widget/TextView;

.field protected contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field protected contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

.field controllerSearch:Lde/telekom/epub/search/ControllerSearch;

.field protected currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field private currentTocIndex:I

.field final defaultOnTouchListener:Landroid/view/View$OnTouchListener;

.field protected deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

.field protected document:Lde/telekom/epub/dom/interfaces/Document;

.field protected documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

.field protected dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

.field private dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

.field private endOfDocumentLocationObject:Lde/telekom/epub/dom/interfaces/Location;

.field private externalUriToBeOpenedAfterWlanIsReady:Landroid/net/Uri;

.field protected filePath:Ljava/lang/String;

.field private finishByKillIntent:Z

.field protected fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

.field protected headMenu:Landroid/widget/LinearLayout;

.field protected homeButtonSettingReader:I

.field private imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

.field private initialFontSizeIndex:I

.field protected final isFinishingSynchonious:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isKillActivityReceiverRegistered:Z

.field protected isMenuVisible:Z

.field protected isNavigating:Z

.field protected isNavigationMenuVisible:Z

.field private isReadium:Z

.field protected isRecommendationScreenShown:Z

.field private isSyncReceiverRegistered:Z

.field protected volatile isSyncing:Z

.field private isTOCEnabled:Z

.field private justCreated:Z

.field private killActivityReceiver:Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

.field private lastScreenOrientation:I

.field protected leftHandModeActivated:Z

.field private lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

.field protected final mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

.field private mShouldShowRecommendation:Z

.field protected mUserTurned:Z

.field private mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

.field private mainMenuButtonBackToInternalLinkLocationTxt:Landroid/widget/TextView;

.field private mainMenuButtonBookmarks:Landroid/view/View;

.field private mainMenuButtonBrightness:Landroid/view/View;

.field protected mainMenuButtonBuyExtract:Landroid/widget/Button;

.field private mainMenuButtonFeedback:Landroid/view/View;

.field private mainMenuButtonFont:Landroid/view/View;

.field private mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

.field private mainMenuButtonForwardToInternalLinkLocationTxt:Landroid/widget/TextView;

.field private mainMenuButtonRotate:Landroid/view/View;

.field private mainMenuButtonSaveSample:Landroid/view/View;

.field private mainMenuButtonSearch:Landroid/view/View;

.field private mainMenuButtonTOC:Landroid/view/View;

.field private mainMenuButtonTextReflow:Landroid/widget/TextView;

.field private menuHeaderEditButton:Landroid/widget/Button;

.field private menuHeaderReadyButton:Landroid/widget/Button;

.field protected navigateToLocationRunnable:Ljava/lang/Runnable;

.field protected navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

.field protected navigationChapterPosition:Lde/telekom/epub/ui/views/TelekomTextView;

.field private navigationGoBackButton:Landroid/widget/LinearLayout;

.field private navigationGoBackButtonText:Landroid/widget/TextView;

.field private navigationGoBackLocationString:Ljava/lang/String;

.field private navigationGoBackPageNumber:I

.field private navigationGoForwardButton:Landroid/widget/LinearLayout;

.field private navigationGoForwardButtonText:Landroid/widget/TextView;

.field private navigationGoForwardLocationString:Ljava/lang/String;

.field private navigationGoForwardPageNumber:I

.field private navigationKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

.field private navigationMenu:Landroid/widget/LinearLayout;

.field private navigationMenuChapterDescriptionFormat:Ljava/lang/String;

.field private navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

.field private navigationMenuPagePosition:Landroid/widget/TextView;

.field protected navigationPagePositionFormat:Ljava/lang/String;

.field private navigationSeekbarArea:Landroid/widget/LinearLayout;

.field private newSyncPositionDialog:Landroid/app/Dialog;

.field private nextChapter:I

.field private occurredAcsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

.field private oldPagingListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

.field private onToggleTouchRequest:Landroid/content/BroadcastReceiver;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private previousChapter:I

.field protected recommendationsLayout:Landroid/widget/LinearLayout;

.field private recosAreaAsync:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

.field private reflowAsyncTask:Landroid/os/AsyncTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/AsyncTask<",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field protected rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

.field private shouldShowBackButtonForInternalLink:Z

.field private shouldShowForwardButtonForInternalLink:Z

.field protected showFontDialog:Z

.field protected sliderSeekbar:Landroid/widget/SeekBar;

.field private syncBeforeHibernationReceiver:Landroid/content/BroadcastReceiver;

.field private synchronizeDeliverable:Z

.field private tap2flipReceiver:Landroid/content/BroadcastReceiver;

.field private tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

.field public touchEnabled:Z

.field private wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1162
    const-class v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 1163
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->LOG_TAG:Ljava/lang/String;

    .line 1168
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    .line 1173
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    .line 1178
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    const/4 v0, 0x0

    .line 1181
    sput-boolean v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->IS_READING_MODE:Z

    .line 1291
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1292
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060126

    .line 1293
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_FLING_DISTANCE_PIXEL:I

    .line 1296
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1297
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600db

    .line 1298
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_GESTURE_DISTANCE_PIXEL:I

    .line 1300
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060128

    .line 1301
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    const/4 v0, 0x0

    .line 168
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->leftHandModeActivated:Z

    const/4 v1, 0x1

    .line 169
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->justCreated:Z

    const/4 v2, 0x0

    .line 175
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recosAreaAsync:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    .line 1214
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    .line 1218
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating:Z

    .line 1223
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 1227
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigationMenuVisible:Z

    .line 1228
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTOCEnabled:Z

    .line 1247
    new-instance v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;

    invoke-direct {v3, p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DocumentErrorEventListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    .line 1275
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    .line 1276
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    .line 1277
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->occurredAcsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    .line 1278
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToAdobeDrmError:Z

    .line 1279
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToRmsdkErrorCode:Z

    .line 1280
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToLCPCareError:Z

    .line 1282
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationPagePositionFormat:Ljava/lang/String;

    .line 1286
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const/4 v3, -0x1

    .line 1287
    iput v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    .line 1303
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mUserTurned:Z

    .line 1304
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    .line 1305
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    .line 1306
    iput v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initialFontSizeIndex:I

    .line 1308
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    .line 1309
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    .line 1311
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    .line 1312
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showFontDialog:Z

    .line 1315
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncReceiverRegistered:Z

    .line 1316
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->synchronizeDeliverable:Z

    .line 1320
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncing:Z

    .line 1321
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->newSyncPositionDialog:Landroid/app/Dialog;

    .line 1322
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->externalUriToBeOpenedAfterWlanIsReady:Landroid/net/Uri;

    .line 1324
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    .line 1328
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->touchEnabled:Z

    .line 1365
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    .line 1910
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$5;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->defaultOnTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    return-object p0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    return-object p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListAreaTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->oldPagingListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    return-object p1
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->reflowAsyncTask:Landroid/os/AsyncTask;

    return-object p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->clearMainMenuButtons()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonRotate:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    return p0
.end method

.method static synthetic access$1802(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)I
    .locals 0

    .line 164
    iput p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    return p1
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFont:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSearch:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFeedback:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showFeedbackDialogInfo(I)V

    return-void
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSaveSample:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dismissFeedbackDialogInfo()V

    return-void
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/KeyboardView;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z
    .locals 0

    .line 164
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    return p0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationSeekbarArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/TocListAdapter;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    return-object p0
.end method

.method static synthetic access$3202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/adapter/TocListAdapter;)Lde/telekom/epub/ui/adapter/TocListAdapter;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    return-object p1
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->partialUpdateChapterPosition()V

    return-void
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->nextChapter:I

    return p0
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentTocIndex:I

    return p0
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->previousChapter:I

    return p0
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->occurredAcsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object p0
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackLocationString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->occurredAcsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    return-object p1
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackPageNumber:I

    return p0
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardLocationString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    iget p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardPageNumber:I

    return p0
.end method

.method static synthetic access$4500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuPagePosition:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setNavigationPagePosition(I)V

    return-void
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Ljava/util/List;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->bookRecommendations:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/provider/CoverImageProvider;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    return-object p0
.end method

.method static synthetic access$4902(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/provider/CoverImageProvider;)Lde/telekom/epub/provider/CoverImageProvider;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    return-object p1
.end method

.method static synthetic access$5000(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSample(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)Z
    .locals 0

    .line 164
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishByKillIntent:Z

    return p1
.end method

.method static synthetic access$5100(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hasPurchaseUrl(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$5200(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    return-void
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->toTheShopBuy(Z)V

    return-void
.end method

.method static synthetic access$6000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->toogleEditMode()V

    return-void
.end method

.method static synthetic access$6100()Ljava/lang/String;
    .locals 1

    .line 164
    sget-object v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleUpdateOfSleepscreen()V

    return-void
.end method

.method static synthetic access$6600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onReaderIsGoingToBeFinished()V

    return-void
.end method

.method static synthetic access$6700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initNavigationMenuChapterBar()V

    return-void
.end method

.method static synthetic access$6800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startSyncAwake()V

    return-void
.end method

.method static synthetic access$6900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/wifi/WifiHandler;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->resetBookmarkEditMode()V

    return-void
.end method

.method static synthetic access$7000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I
    .locals 0

    .line 164
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getRootViewId()I

    move-result p0

    return p0
.end method

.method static synthetic access$7202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)Z
    .locals 0

    .line 164
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    return p1
.end method

.method static synthetic access$7302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)Z
    .locals 0

    .line 164
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    return p1
.end method

.method static synthetic access$7400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideRecommendations()V

    return-void
.end method

.method static synthetic access$7500(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/view/View;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initTouchToLeaveRecommendations(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$7600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recosAreaAsync:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    return-object p0
.end method

.method static synthetic access$7602(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;)Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recosAreaAsync:Lde/telekom/epub/ui/activities/BasicViewerActivity$RecommendationAreaAsyncTask;

    return-object p1
.end method

.method static synthetic access$7900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 164
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startSyncBeforeHibernation()V

    return-void
.end method

.method static synthetic access$8200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/app/Dialog;
    .locals 0

    .line 164
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->newSyncPositionDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$8202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->newSyncPositionDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$8302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->externalUriToBeOpenedAfterWlanIsReady:Landroid/net/Uri;

    return-object p1
.end method

.method private adaptViewPropertiesToNewOrientation()V
    .locals 4

    const v0, 0x7f0806ee

    .line 3485
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3486
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 3487
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060349

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 3488
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 3866
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3867
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 3869
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private checkWlanToStartSyncAwake()V
    .locals 4

    .line 2530
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    .line 2531
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v3, "onPause() isWifiConnected false with thread name %s"

    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2532
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$18;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$18;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {p0, v2, v2, v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    .line 2548
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "onPause() isWifiConnected true and start sync <----> with thread %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2549
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startSyncAwake()V

    :goto_0
    return-void
.end method

.method private clearMainMenuButtons()V
    .locals 2

    .line 1419
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1420
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1421
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonRotate:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1423
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFont:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 1424
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method private destroyLightDialog()V
    .locals 1

    .line 3859
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-eqz v0, :cond_0

    .line 3860
    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 3862
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    return-void
.end method

.method private dismissFeedbackDialogInfo()V
    .locals 1

    .line 774
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    if-eqz v0, :cond_0

    .line 775
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private findCommonViews()V
    .locals 4

    .line 1516
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findHeadMenuViews()V

    .line 1517
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findNavigationMenuViews()V

    const v0, 0x7f08069e

    .line 1519
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    const v0, 0x7f0800b9

    .line 1520
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListAreaTitle:Landroid/widget/TextView;

    const v0, 0x7f0800e6

    .line 1522
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const v0, 0x7f0800c2

    .line 1523
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 1524
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0800b8

    .line 1526
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 1527
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private findHeadMenuViews()V
    .locals 2

    const v0, 0x7f0806cb

    .line 1497
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    const v0, 0x7f0806d2

    .line 1498
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFont:Landroid/view/View;

    const v0, 0x7f0806cf

    .line 1499
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    const v0, 0x7f0806d5

    .line 1500
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    const v0, 0x7f0806d9

    .line 1501
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    const v0, 0x7f0806d8

    .line 1502
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSearch:Landroid/view/View;

    const v0, 0x7f0806d6

    .line 1503
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonRotate:Landroid/view/View;

    const v0, 0x7f0806ce

    .line 1504
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    const v0, 0x7f0806d0

    .line 1505
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    const v0, 0x7f0806d1

    .line 1506
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFeedback:Landroid/view/View;

    const v0, 0x7f0806d7

    .line 1507
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSaveSample:Landroid/view/View;

    const v0, 0x7f0800be

    .line 1509
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    const v1, 0x7f0e0089

    .line 1510
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    const v0, 0x7f0800bc

    .line 1511
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    return-void
.end method

.method private findNavigationMenuViews()V
    .locals 2

    const v0, 0x7f0806fc

    .line 1476
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f0806ff

    .line 1478
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationSeekbarArea:Landroid/widget/LinearLayout;

    .line 1479
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f0806fd

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    .line 1480
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f080700

    .line 1481
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButton:Landroid/widget/LinearLayout;

    .line 1482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f080701

    .line 1483
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButtonText:Landroid/widget/TextView;

    .line 1484
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f080702

    .line 1485
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButton:Landroid/widget/LinearLayout;

    .line 1486
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const v1, 0x7f080703

    .line 1487
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButtonText:Landroid/widget/TextView;

    const v0, 0x7f0806cc

    .line 1489
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

    const v0, 0x7f0806cd

    .line 1490
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocationTxt:Landroid/widget/TextView;

    const v0, 0x7f0806d3

    .line 1491
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

    const v0, 0x7f0806d4

    .line 1492
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocationTxt:Landroid/widget/TextView;

    return-void
.end method

.method private fixOrientation()V
    .locals 2

    .line 3132
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 3133
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method private generateResellerUrl(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 3

    .line 3783
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 3784
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3785
    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 3788
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 3786
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3790
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "reseller_id="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "&client_type="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getClientType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3792
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getChannelId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3793
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&channelId="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3795
    :cond_2
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private handleUpdateOfSleepscreen()V
    .locals 4

    .line 2316
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSetting()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 2318
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$12;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private hasPurchaseUrl(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 2

    .line 1089
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 1090
    invoke-static {p1}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private hideRecommendations()V
    .locals 2

    .line 1752
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 1753
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rootView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->recommendationsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 1755
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    .line 1756
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initSensorManager()V

    return-void
.end method

.method private initNavigationMenu()V
    .locals 3

    .line 2044
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->defaultOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2045
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationKeyBoardListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    .line 2046
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    .line 2047
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2048
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButton:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2049
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2050
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v1, 0x7f080704

    .line 2052
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuPagePosition:Landroid/widget/TextView;

    .line 2053
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0e061a

    .line 2054
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationPagePositionFormat:Ljava/lang/String;

    return-void
.end method

.method private initNavigationMenuChapterBar()V
    .locals 3

    .line 2059
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$NavigationMenuChapterBarClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    const v1, 0x7f0806f6

    .line 2060
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    .line 2061
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    const v2, 0x7f0806f8

    .line 2062
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    const v2, 0x7f0806f7

    .line 2063
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    .line 2064
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2065
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0806f9

    .line 2068
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    .line 2069
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2070
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    const v1, 0x7f0806fb

    .line 2071
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterPosition:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 2072
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    const v1, 0x7f0806fa

    .line 2073
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    return-void
.end method

.method private initRecommendations()V
    .locals 1

    .line 3099
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$27;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initTouchToLeaveRecommendations(Landroid/view/View;)V
    .locals 4

    .line 3144
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rootView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 3145
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06023d

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    int-to-float v0, v0

    mul-float v1, v1, v0

    float-to-int v0, v1

    .line 3148
    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$28;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private isNotesDocument()Z
    .locals 2

    .line 1947
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v0

    sget v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-ne v0, v1, :cond_0

    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    .line 1948
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isSample(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 2

    .line 1940
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview()Z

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

.method private loadDeliverable(J)Z
    .locals 0

    .line 2144
    :try_start_0
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_0

    .line 2146
    invoke-static {p0, p1}, Lde/telekom/epub/business/DataFacade;->getDogearsByDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDogears(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 2150
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private onReaderIsGoingToBeFinished()V
    .locals 2

    .line 2698
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2699
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showProgressDialog(ZZ)V

    .line 2700
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideProgressDialog()V

    .line 2701
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    .line 2703
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rootView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 2704
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    if-nez v0, :cond_1

    .line 2705
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rootView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 2709
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private partialUpdateChapterPosition()V
    .locals 4

    .line 3236
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    if-eqz v0, :cond_0

    .line 3238
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "PartialUpdate -> chapterName = %s"

    .line 3239
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3241
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTocListIndex()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentTocIndex:I

    .line 3243
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPreviousChapter()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->previousChapter:I

    .line 3244
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getNextChapter()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->nextChapter:I

    :cond_0
    return-void
.end method

.method private refreshDeliverableRecos()V
    .locals 4

    .line 2297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    .line 2298
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingId()Ljava/lang/String;

    move-result-object v0

    .line 2299
    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getShoppingMallRecos(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->bookRecommendations:Ljava/util/List;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 2300
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v2

    .line 2309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->bookRecommendations:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    const-string v0, "reco -> recommendations for %s already available: %s"

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    :goto_0
    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v2, "reco -> no recommendations available for %s, downloading.."

    .line 2301
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2302
    invoke-static {v0}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->getDeliverableJsonRecos(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$Lak2m8-ZknZE5B_lveoTEk86ifI;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)V

    .line 2303
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 2307
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private refreshSampleButtonVisibility()V
    .locals 2

    .line 756
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSaveSample:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 757
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSampleUploadable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private registerKillReaderReceiver()V
    .locals 2

    .line 2855
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->killActivityReceiver:Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

    if-nez v0, :cond_0

    .line 2856
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->killActivityReceiver:Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

    .line 2858
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER_WHEN_FILE_AWAY_ONLY"

    .line 2859
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2860
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->killActivityReceiver:Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 2861
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isKillActivityReceiverRegistered:Z

    return-void
.end method

.method private registerPagingButtonDeactivateTouchListener()V
    .locals 3

    .line 2784
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 2785
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$22;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    .line 2798
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "TOGGLE_TOUCH_REQUESTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private registerSyncReceiver()V
    .locals 4

    .line 3601
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 3602
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3603
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 3604
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->synchronizeDeliverable:Z

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    .line 3605
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    aput-object v3, v0, v1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v1

    const/4 v1, 0x3

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v3, :cond_1

    const-string v3, "null"

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    :goto_1
    aput-object v3, v0, v1

    const/4 v1, 0x4

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->synchronizeDeliverable:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v1, "registerSyncReceiver()  deliverable=%s  getPrefIsWifiActive():%s  hasRefreshToken():%s  isOfflineEdata():%s -> synchronizeDeliverable=%s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3606
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->synchronizeDeliverable:Z

    if-eqz v0, :cond_3

    .line 3607
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->syncBeforeHibernationReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_2

    .line 3608
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$SyncBeforeHibernationReceiver;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->syncBeforeHibernationReceiver:Landroid/content/BroadcastReceiver;

    .line 3610
    :cond_2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "ACTION_SLEEP_MODE_START"

    .line 3611
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 3612
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->syncBeforeHibernationReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3613
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncReceiverRegistered:Z

    :cond_3
    return-void
.end method

.method private registerTap2FlipReceiver()V
    .locals 3

    .line 2802
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tap2flipReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 2803
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$23;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$23;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tap2flipReceiver:Landroid/content/BroadcastReceiver;

    .line 2816
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tap2flipReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "de.telekom.epub.action.PAGETURN_FORWARD"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 2817
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tap2flipReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "de.telekom.epub.action.PAGETURN_BACKWARD"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private resetBookmarkEditMode()V
    .locals 2

    .line 2887
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 2888
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private setNavigationPagePosition(I)V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 2908
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "setNavigationPagePosition(): %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2909
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v1

    double-to-int v1, v1

    .line 2910
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationPagePositionFormat:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    add-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v0

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 2911
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuPagePosition:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2912
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez p1, :cond_1

    .line 2913
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    if-eqz p1, :cond_0

    .line 2914
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2916
    :cond_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    if-eqz p1, :cond_1

    .line 2917
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private showFeedbackDialogInfo(I)V
    .locals 1

    .line 766
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    if-nez v0, :cond_0

    .line 767
    new-instance v0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    .line 769
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->setInfoType(I)V

    .line 770
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->show()V

    return-void
.end method

.method private showMarkAsFinishedDialog(Z)V
    .locals 14

    const v0, 0x7f0e05f7

    .line 1957
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e05f6

    .line 1958
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e05f5

    .line 1959
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v0, 0x7f0e05f4

    .line 1960
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1961
    new-instance v8, Lde/telekom/epub/ui/activities/BasicViewerActivity$6;

    invoke-direct {v8, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$6;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    .line 1970
    new-instance v9, Lde/telekom/epub/ui/activities/BasicViewerActivity$7;

    invoke-direct {v9, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$7;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v1, p0

    .line 1978
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 1980
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showMarkAsFinishedDialogForReadingSample(Z)V
    .locals 16

    move-object/from16 v15, p0

    move/from16 v0, p1

    .line 1990
    iget-object v1, v15, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1992
    new-instance v8, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;

    invoke-direct {v8, v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$8;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    .line 1997
    new-instance v9, Lde/telekom/epub/ui/activities/BasicViewerActivity$9;

    invoke-direct {v9, v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$9;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    .line 2003
    new-instance v10, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;

    invoke-direct {v10, v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$10;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)V

    const v0, 0x7f0e05f7

    .line 2013
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v0, 0x7f0e029d

    .line 2014
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e029b

    .line 2017
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v0, 0x7f0e029c

    .line 2018
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v0, 0x7f0e00bd

    .line 2019
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v0, p0

    .line 2011
    invoke-static/range {v0 .. v14}, Lde/telekom/epub/ui/dialog/DialogFactory;->createThreeButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 2027
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V
    .locals 1

    const/4 v0, 0x0

    .line 1094
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1095
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;->executeClickAction()V

    :cond_0
    return-void
.end method

.method private startSyncAwake()V
    .locals 4

    .line 2557
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2560
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 2561
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Z)V

    const/4 v3, 0x0

    .line 2562
    invoke-virtual {v0, v1, v3, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 2563
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method

.method private startSyncBeforeHibernation()V
    .locals 5

    .line 3516
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 3517
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableMetadata()V

    .line 3518
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3519
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 3520
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Z)V

    .line 3521
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->setSyncBeforeHibernationMode()V

    .line 3522
    new-instance v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity$ReleaseWakelockListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    invoke-virtual {v0, v1, v3, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 3523
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    :cond_0
    return-void
.end method

.method private toTheShopBuy(Z)V
    .locals 2

    .line 1100
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    .line 1101
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 1102
    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 1103
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method

.method private toTheShopBuyCustomUrl(Z)V
    .locals 3

    .line 1107
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    .line 1108
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShop()Ljava/lang/String;

    move-result-object p1

    .line 1109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "shop: %s"

    .line 1110
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1111
    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 1112
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method

.method private toogleEditMode()V
    .locals 4

    .line 3211
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->isEditMode()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 3212
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setEditMode(Z)V

    .line 3213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 3214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 3216
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->setEditMode(Z)V

    .line 3217
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 3218
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 3220
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearListAdapter:Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private unregisterKillReaderReceiver()V
    .locals 1

    .line 3225
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isKillActivityReceiverRegistered:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 3226
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isKillActivityReceiverRegistered:Z

    .line 3227
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->killActivityReceiver:Lde/telekom/epub/ui/activities/BasicViewerActivity$KillActivityReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method

.method private unregisterSyncReceiver()V
    .locals 1

    .line 3618
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncReceiverRegistered:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 3619
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncReceiverRegistered:Z

    .line 3620
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->syncBeforeHibernationReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    return-void
.end method

.method private updateFontSizeGlobalDefault()V
    .locals 3

    .line 2669
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initialFontSizeIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 2670
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    .line 2672
    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getFontSizeArray()[I

    move-result-object v1

    .line 2673
    array-length v2, v1

    if-ltz v2, :cond_0

    array-length v2, v1

    if-gt v0, v2, :cond_0

    .line 2674
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    add-int/lit8 v0, v0, -0x1

    aget v0, v1, v0

    invoke-virtual {v2, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefEPubReaderFontsize(I)V

    :cond_0
    return-void
.end method

.method private updateNavigationButtonVisibility(D)V
    .locals 7

    .line 3328
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 3329
    move-object p1, p0

    check-cast p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTocListIndex()I

    move-result p2

    .line 3330
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getSizeOfTocList()I

    move-result p1

    if-gez p2, :cond_0

    .line 3333
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 3335
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-ne p2, p1, :cond_1

    .line 3338
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 3340
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 3343
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0, v2}, Lde/telekom/epub/dom/interfaces/Document;->getTocPagePrevious(Z)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmpl-double v0, v3, v5

    if-nez v0, :cond_3

    .line 3344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 3346
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonPrevious:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3348
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->isPageInLastChapter(D)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 3349
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 3351
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarButtonNext:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-void
.end method


# virtual methods
.method protected adaptSeekBarSlider()V
    .locals 5

    .line 2106
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageNumber()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x64

    int-to-double v1, v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public abstract addSelection(Landroid/util/Pair;)I
.end method

.method public calculatePageNumber(Ljava/lang/String;)D
    .locals 3

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    if-eqz p1, :cond_1

    .line 1393
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v2, :cond_0

    goto :goto_0

    .line 1399
    :cond_0
    invoke-interface {v2, p1}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1401
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    .line 1402
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_1
    :goto_0
    return-wide v0
.end method

.method protected abstract checkForDogEarsOnPages(D)V
.end method

.method protected abstract closeDocument()V
.end method

.method protected closeReader(Z)V
    .locals 1

    .line 1923
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->endBenchmark()V

    .line 1924
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isOnDocumentEndPosition()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNotesDocument()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1925
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Landroid/app/Activity;)V

    .line 1926
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSample(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1928
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showMarkAsFinishedDialogForReadingSample(Z)V

    goto :goto_0

    .line 1931
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showMarkAsFinishedDialog(Z)V

    goto :goto_0

    .line 1934
    :cond_1
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    .line 1936
    :goto_0
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NpsScoreActivity;->showCloseBookMetrics(Landroid/content/Context;)V

    return-void
.end method

.method public compare(Lde/telekom/epub/business/beans/BeanBookmark;Lde/telekom/epub/business/beans/BeanBookmark;)I
    .locals 2

    .line 1444
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanBookmark;->getDocumentPosition()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide v0

    .line 1445
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanBookmark;->getDocumentPosition()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->calculatePageNumber(Ljava/lang/String;)D

    move-result-wide p1

    .line 1446
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method

.method protected deleteDocument()Z
    .locals 2

    .line 1456
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeDocument()V

    .line 1457
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    .line 1459
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1460
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1461
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1462
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFileRecursive(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected deregisterRmsdkErrorEventListener()V
    .locals 2

    .line 1471
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getRMEventHandler()Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->removeErrorEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;)V

    return-void
.end method

.method protected detectLightGesture(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 3831
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->processMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 2491
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 2492
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "BasicViewerActivity.dispatchKeyEvent(%s)"

    invoke-static {v3, v2}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 2493
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2494
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->homeButtonSettingReader:I

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 2495
    :cond_0
    sget-object p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Detected homebutton press, finishing ReaderActivity now!"

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 2496
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeReader(Z)V

    :cond_1
    return v1

    .line 2500
    :cond_2
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public disposeAll()V
    .locals 1

    .line 3873
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3874
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method protected finishReader(Z)V
    .locals 1

    .line 2034
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onReaderIsGoingToBeFinished()V

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    const/4 v0, 0x0

    .line 2036
    invoke-super {p0, p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    goto :goto_0

    .line 2038
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    :goto_0
    return-void
.end method

.method public abstract getControllerSearch()Lde/telekom/epub/search/ControllerSearch;
.end method

.method public getCurrentPageLocation()Ljava/lang/String;
    .locals 1

    .line 1534
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_0

    .line 1535
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1537
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getCurrentPageNumber()I
.end method

.method public getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 1

    .line 3625
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object v0
.end method

.method public getDocument()Lde/telekom/epub/dom/interfaces/Document;
    .locals 1

    .line 762
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-object v0
.end method

.method public getLastScreenOrientation()I
    .locals 1

    .line 1553
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    return v0
.end method

.method public abstract getPageCount()D
.end method

.method protected abstract getReaderType()I
.end method

.method handleIntent(Landroid/content/Intent;)V
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1570
    sget-object v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-string v2, "handleIntent(%s) from Activity: %s"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_9

    const-string v0, "de.telekom.epub.ui.activities.basicvieweractivity.allowToShowRecommendation"

    .line 1574
    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mShouldShowRecommendation:Z

    .line 1576
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ACTION_START_PDF_VIEWER_FROM_DELIVERABLE"

    .line 1578
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    const-wide/16 v4, -0x1

    if-nez v2, :cond_5

    const-string v2, "ACTION_START_EPUB_VIEWER_FROM_DELIVERABLE"

    .line 1579
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    if-eqz v2, :cond_0

    const-string v2, "android.intent.action.VIEW"

    .line 1580
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "de.telekom.epub.intent.ACTION_START_TXT_VIEWER"

    .line 1594
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1595
    invoke-virtual {p1, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    const-string v0, "cde.telekom.epub.EXTRA_EXTRACTED_TEXT_AVAILABLE"

    .line 1596
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1

    .line 1600
    invoke-direct {p0, v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->loadDeliverable(J)Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    .line 1601
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    :cond_1
    return-void

    :cond_2
    const-string v1, "ACTION_START_READER_FROM_PATH"

    .line 1608
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "com.telekom.epub.application.EXTRA_FILE_PATH"

    .line 1609
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    goto :goto_1

    .line 1612
    :cond_3
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    if-eqz p1, :cond_4

    goto :goto_1

    .line 1613
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "ViewerActivity was started with the wrong action."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1581
    :cond_5
    :goto_0
    invoke-virtual {p1, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-eqz v6, :cond_8

    .line 1583
    invoke-direct {p0, v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->loadDeliverable(J)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1584
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    :cond_6
    const-string v2, "de.telekom.epub.ui.activities.basicvieweractivity.shouldShowFontDialog"

    .line 1586
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showFontDialog:Z

    .line 1616
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_7

    .line 1619
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->filePath:Ljava/lang/String;

    return-void

    .line 1617
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "filePath is not allowed to be null or empty. Action intent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    new-array p1, v1, [Ljava/lang/Object;

    const-string v0, "Invalid deliverable primary key given by intent."

    .line 1588
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1589
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void

    .line 1572
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter intent is not allowed to be null."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public handleStatusbarIsShowing(Z)V
    .locals 2

    const/16 v0, 0x800

    const/16 v1, 0x400

    if-eqz p1, :cond_0

    .line 1657
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 1658
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    goto :goto_0

    .line 1660
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1661
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    return-void
.end method

.method protected handleTOCButtonClick()V
    .locals 9

    const/4 v0, 0x1

    .line 1666
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 1667
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 1668
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 1669
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1671
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    if-nez v0, :cond_2

    .line 1672
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getTocList()Ljava/util/List;

    move-result-object v5

    .line 1673
    new-instance v0, Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v6, 0x0

    new-instance v7, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;

    invoke-direct {v7, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iget-boolean v8, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lde/telekom/epub/ui/adapter/TocListAdapter;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;Z)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    goto :goto_1

    .line 1677
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    if-nez v0, :cond_2

    .line 1679
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 1680
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0, v2}, Lde/telekom/epub/dom/interfaces/Document;->getTocEntries(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 1682
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    move-object v5, v0

    .line 1684
    new-instance v0, Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    new-instance v7, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;

    invoke-direct {v7, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iget-boolean v8, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lde/telekom/epub/ui/adapter/TocListAdapter;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;Z)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    .line 1688
    :cond_2
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const v1, 0x7f0e05e4

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 1689
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f09002a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 1690
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 1691
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->setNumberOfElementsPerPage(I)V

    .line 1693
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1694
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentTocIndex:I

    goto :goto_2

    .line 1695
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_4

    .line 1696
    check-cast v0, Lde/telekom/epub/dom/rmsdk/RMDocument;

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMDocument;->getTocEntryCurrentIndex()I

    move-result v0

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    .line 1698
    :goto_2
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tocListHandler:Lde/telekom/epub/ui/adapter/TocListAdapter;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/adapter/TocListAdapter;->setCurrentTocIndex(I)V

    .line 1699
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/PagingView;->gotoElement(I)V

    .line 1701
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListAreaTitle:Landroid/widget/TextView;

    const v2, 0x7f0e05e6

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1702
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1703
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->oldPagingListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    .line 1704
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected hasDogearOnCurrentPage()Z
    .locals 4

    .line 454
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 457
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 458
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    if-eqz v0, :cond_2

    if-nez v2, :cond_1

    goto :goto_0

    .line 462
    :cond_1
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v3, v0, v2}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method protected hideBackToInternalLinkLocationButton()V
    .locals 2

    .line 1712
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1713
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    .line 1714
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected hideContentList()V
    .locals 2

    .line 1731
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1732
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 1733
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1734
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 1735
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->clearMainMenuButtons()V

    .line 1736
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->oldPagingListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    :cond_0
    return-void
.end method

.method protected hideForwardToInternalLinkLocationButton()V
    .locals 2

    .line 1723
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1724
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    .line 1725
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected hideNavigationMenu()V
    .locals 2

    .line 1742
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 1743
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, -0x1

    .line 1744
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackPageNumber:I

    const/4 v0, 0x0

    .line 1745
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigationMenuVisible:Z

    .line 1746
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.action.OVERLAY_DETACHED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method protected initCurrentFontSettings()V
    .locals 2

    .line 1779
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v0

    .line 1780
    sget v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    if-eq v0, v1, :cond_0

    sget v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-ne v0, v1, :cond_2

    .line 1782
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1783
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDeliverableSettings(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    goto :goto_0

    .line 1785
    :cond_1
    invoke-static {}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getDefaultSettings()Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 1788
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->getElementsEnumIndex()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initialFontSizeIndex:I

    :cond_2
    return-void
.end method

.method protected initDogearController()V
    .locals 3

    .line 1764
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1765
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 1767
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 1768
    new-instance v2, Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-direct {v2, v0}, Lde/telekom/epub/ui/controller/ControllerDogears;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 1769
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->addEventListener(Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;)V

    :cond_1
    return-void
.end method

.method protected initMainMenuViews()V
    .locals 5

    .line 1798
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    .line 1800
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFont:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1801
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1802
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1803
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1804
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFeedback:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1806
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->refreshSampleButtonVisibility()V

    .line 1807
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSaveSample:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1808
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonRotate:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1809
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_1

    .line 1810
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonRotate:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1812
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1813
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1814
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1815
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1818
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->defaultOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1819
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderReadyButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1827
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->menuHeaderEditButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800ba

    .line 1835
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1836
    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$3;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060204

    .line 1843
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f08069d

    .line 1845
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    .line 1846
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    const v3, 0x7f06011b

    invoke-static {v0, v1, v3}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 1849
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1850
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFeedback:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1852
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v3, :cond_2

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    const/16 v3, 0x430

    if-gt v0, v3, :cond_2

    .line 1853
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1857
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v0

    .line 1858
    sget v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-ne v0, v3, :cond_4

    .line 1859
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1860
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v3, :cond_3

    .line 1861
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1862
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    const v3, 0x7f0e0301

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 1864
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1865
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1867
    :cond_4
    sget v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    if-ne v0, v3, :cond_5

    .line 1868
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonFont:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1869
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1871
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1874
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_6

    .line 1875
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v3, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v3, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1876
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 1878
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1881
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_7

    .line 1882
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBookmarks:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1883
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTextReflow:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1884
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1887
    :cond_7
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1888
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 1890
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBrightness:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    const v0, 0x7f0800b1

    .line 1893
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$4;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1903
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTOCEnabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1904
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->defaultOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1905
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->defaultOnTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1907
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initNavigationMenu()V

    return-void
.end method

.method protected initPageSlider()V
    .locals 6

    .line 2086
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    if-eqz v0, :cond_0

    .line 2087
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageNumber()I

    move-result v0

    .line 2088
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v1

    .line 2089
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    const/16 v4, 0x64

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2090
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->adaptSeekBarSlider()V

    .line 2092
    new-instance v3, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v1, v4

    invoke-direct {v3, v1, v2, p0}, Lde/telekom/epub/ui/listeners/PageSliderChangeListener;-><init>(DLde/telekom/epub/ui/listeners/PageSliderChangeListener$OnPageSelectedListener;)V

    .line 2093
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2094
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setNavigationPagePosition(I)V

    :cond_0
    return-void
.end method

.method initScreenOrientation()V
    .locals 3

    .line 1624
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 1625
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastScreenOrientation()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    .line 1627
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1628
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLastScreenOrientationReader()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    .line 1629
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v1, :cond_1

    .line 1630
    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastScreenOrientation(I)V

    .line 1633
    :cond_1
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setRequestedOrientation(I)V

    .line 1634
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1635
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/16 v2, 0x8

    if-eq v0, v2, :cond_2

    goto :goto_0

    :cond_2
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "open deliverable in reverse landscape"

    .line 1643
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "open deliverable in portrait"

    .line 1637
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "open deliverable in landscape"

    .line 1640
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    :goto_0
    return-void
.end method

.method protected initSensorManager()V
    .locals 4

    .line 2739
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2740
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;ZZ)V

    .line 2772
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->justCreated:Z

    if-eqz v0, :cond_0

    .line 2773
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->justCreated:Z

    .line 2774
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    goto :goto_0

    .line 2776
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result v0

    .line 2778
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setRequestedOrientation(I)V

    .line 2779
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {v1, p0, v0, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    :cond_1
    return-void
.end method

.method public isAfterLastPage()Z
    .locals 6

    .line 2114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2115
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->endOfDocumentLocationObject:Lde/telekom/epub/dom/interfaces/Location;

    if-nez v2, :cond_0

    .line 2116
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->endOfDocumentLocationObject:Lde/telekom/epub/dom/interfaces/Location;

    .line 2118
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 2119
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->endOfDocumentLocationObject:Lde/telekom/epub/dom/interfaces/Location;

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    .line 2120
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    .line 2121
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    cmpl-double v0, v4, v2

    if-ltz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isInSearchMode()Z
    .locals 1

    .line 2680
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isNavigating()Z
    .locals 1

    .line 1428
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating:Z

    return v0
.end method

.method protected abstract isOnDocumentEndPosition()Z
.end method

.method protected isTapEnabled()Z
    .locals 1

    .line 2129
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    if-eqz v0, :cond_1

    .line 2130
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public synthetic lambda$refreshDeliverableRecos$0$BasicViewerActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const-string p1, "reco -> download for pubId = %s => %s"

    .line 2304
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2305
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, p2}, Lde/telekom/epub/business/commands/backend/CommandGetRecommendationsForPublishing;->insertBookRecommendationsAndPreloadCovers(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->bookRecommendations:Ljava/util/List;

    return-void
.end method

.method public synthetic lambda$showInBookLightDialog$1$BasicViewerActivity(Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x0

    .line 3848
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    return-void
.end method

.method protected makeMenuInvisible()V
    .locals 2

    .line 2177
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-eqz v0, :cond_0

    .line 2178
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->clearMainMenuButtons()V

    .line 2179
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 2180
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    .line 2181
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 2184
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideNavigationMenu()V

    return-void
.end method

.method protected makeMenuVisible()V
    .locals 3

    .line 2192
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2196
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->headMenu:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2198
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 2201
    :cond_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    return-void
.end method

.method public abstract navigateToLocation(Ljava/lang/String;)V
.end method

.method public abstract navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method

.method public abstract navigateToLocation(Ljava/lang/String;Z)V
.end method

.method public abstract navigateToPage(D)V
.end method

.method public abstract navigateToPage(DZ)V
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 2253
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4

    .line 3458
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 3459
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result p1

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    if-ne p1, v0, :cond_0

    .line 3460
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->adaptViewPropertiesToNewOrientation()V

    .line 3464
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f06034a

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 3466
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f09002a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "list_items_toc= %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const v0, 0x7f0806f9

    .line 3467
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TableLayout;

    .line 3468
    invoke-virtual {v0}, Landroid/widget/TableLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 3469
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    if-eqz p1, :cond_1

    .line 3470
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->dismiss()V

    const/4 p1, 0x0

    .line 3471
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    .line 3473
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-eqz p1, :cond_2

    .line 3474
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getRequestedOrientation()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->handleOrientation(I)V

    .line 3476
    :cond_2
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    if-eqz p1, :cond_3

    .line 3477
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initRecommendations()V

    :cond_3
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 2261
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    .line 2262
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerKillReaderReceiver()V

    .line 2263
    instance-of p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    .line 2264
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleIntent(Landroid/content/Intent;)V

    .line 2265
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->refreshDeliverableRecos()V

    .line 2266
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initScreenOrientation()V

    .line 2268
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x200

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 2269
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x100

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 2271
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findCommonViews()V

    .line 2272
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initMainMenuViews()V

    .line 2273
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initCurrentFontSettings()V

    .line 2275
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeButtonSettingReader()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->homeButtonSettingReader:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 2277
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->disableHomeButton()V

    .line 2280
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getControllerSearch()Lde/telekom/epub/search/ControllerSearch;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    .line 2281
    new-instance p1, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$11;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-direct {p1, v0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;-><init>(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 2

    .line 2340
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$13;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V

    const/high16 v1, 0x300000

    if-eq p1, v1, :cond_2

    const v1, 0x300001

    if-eq p1, v1, :cond_1

    const/high16 v0, 0x400000

    if-eq p1, v0, :cond_0

    .line 2402
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 2381
    :cond_0
    new-instance p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$15;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$15;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 2390
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$16;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$16;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 2400
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createViewerInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 2356
    :cond_1
    new-instance p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 2376
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->occurredAcsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-static {p0, v1, v0, p1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAcsmErrorDialog(Landroid/content/Context;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 2379
    :cond_2
    invoke-static {p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createViewerErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onDestroy()V
    .locals 1

    .line 2411
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterKillReaderReceiver()V

    .line 2412
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeDocument()V

    .line 2413
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->destroyLightDialog()V

    .line 2414
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dismissFeedbackDialogInfo()V

    const/4 v0, 0x0

    .line 2415
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dialogFeedbackInfo:Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    .line 2416
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->disposeAll()V

    .line 2417
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDestroy()V

    return-void
.end method

.method protected onDocumentLoadingComplete()V
    .locals 2

    .line 2425
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 2427
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0, v1}, Lde/telekom/epub/dom/interfaces/Document;->getTocEntries(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2428
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2429
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setTOCEnabled(Z)V

    .line 2430
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initNavigationMenuChapterBar()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2432
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setTOCEnabled(Z)V

    .line 2435
    :cond_1
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleUpdateOfSleepscreen()V

    return-void
.end method

.method public onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 0

    .line 2473
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    return-void
.end method

.method public onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 1

    .line 2464
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->setFontSizeCategory(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 2508
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2510
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->homeButtonSettingReader:I

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTapEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 2513
    :cond_1
    sget-object p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Detected homebutton press, finishing ReaderActivity now!"

    invoke-static {p1, p2}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 2514
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    .line 2515
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    goto :goto_0

    .line 2517
    :cond_2
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeReader(Z)V

    :goto_0
    return v1

    .line 2521
    :cond_3
    invoke-super {p0, p1, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onPageProgressChangedFromUser(D)V
    .locals 0

    double-to-int p1, p1

    .line 2526
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setNavigationPagePosition(I)V

    return-void
.end method

.method protected onPause()V
    .locals 6

    const/4 v0, 0x1

    .line 2571
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->touchEnabled:Z

    .line 2572
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v2, "onPause"

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2573
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tap2flipReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_0

    .line 2574
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v1, 0x0

    .line 2576
    sput-boolean v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->IS_READING_MODE:Z

    .line 2578
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2579
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->dismiss()V

    .line 2581
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2582
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v2, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    .line 2584
    :cond_2
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToAdobeDrmError:Z

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToRmsdkErrorCode:Z

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closingDueToLCPCareError:Z

    if-nez v2, :cond_5

    .line 2585
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v2, :cond_3

    .line 2586
    invoke-virtual {v2}, Lde/telekom/epub/search/ControllerSearch;->resetSearchResults()V

    .line 2590
    :cond_3
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v2, :cond_4

    .line 2591
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDeliverableMetadata()V

    .line 2592
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->synchronizeDeliverable:Z

    if-eqz v2, :cond_4

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncing:Z

    if-nez v2, :cond_4

    sget-boolean v2, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-nez v2, :cond_4

    .line 2593
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->checkWlanToStartSyncAwake()V

    .line 2596
    :cond_4
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->leftHandModeActivated:Z

    .line 2599
    :cond_5
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    iget v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->lastScreenOrientation:I

    invoke-virtual {v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastScreenOrientationReader(I)V

    .line 2600
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateFontSizeGlobalDefault()V

    .line 2602
    new-instance v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    new-array v3, v1, [Ljava/lang/Void;

    .line 2612
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity$19;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 2615
    sget-boolean v2, Lde/telekom/epub/ui/utils/UsbUtils;->HASNEWBOOKTOIMPORT:Z

    if-eqz v2, :cond_6

    .line 2616
    invoke-static {p0, v1}, Lde/telekom/epub/ui/utils/UsbUtils;->broadcastShowProgressDialog(Landroid/content/Context;Z)V

    .line 2617
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v3, "newbookimport"

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2618
    new-instance v2, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;

    new-instance v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$20;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$20;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-direct {v2, v3, v1}, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;-><init>(Ljava/lang/Runnable;Z)V

    .line 2619
    invoke-static {v2}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    .line 2634
    :cond_6
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    monitor-enter v2

    .line 2635
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    const-string v4, "onPause"

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 2636
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x0

    .line 2640
    :goto_0
    :try_start_1
    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishByKillIntent:Z

    const/16 v4, 0x64

    if-eqz v3, :cond_7

    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    if-ge v2, v4, :cond_7

    const-wide/16 v3, 0x32

    .line 2641
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v2, v2, 0x1

    .line 2643
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    monitor-enter v3
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 2644
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "waiting until activity is completely finished! "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2645
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0

    :cond_7
    if-lt v2, v4, :cond_8

    .line 2648
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    monitor-enter v2
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    const-string v3, "Canceled finishing process waiting exceed a maximum delay. Cleanup locks: %s"

    new-array v0, v0, [Ljava/lang/Object;

    .line 2649
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    aput-object v4, v0, v1

    invoke-static {v3, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2650
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishingSynchonious:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    .line 2651
    monitor-exit v2

    goto :goto_1

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception v0

    .line 2654
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 2657
    :cond_8
    :goto_1
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->homeButtonSettingReader:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    .line 2658
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->enableHomeButton()V

    .line 2660
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onToggleTouchRequest:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 2662
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    return-void

    :catchall_2
    move-exception v0

    .line 2636
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method protected onProgressDialogCancel()V
    .locals 2

    .line 2688
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2689
    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    .line 2691
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->reflowAsyncTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2692
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->reflowAsyncTask:Landroid/os/AsyncTask;

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_1
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 2718
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onResume()V

    .line 2719
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 2721
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->checkConditionsOf2ss(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2722
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->sendWiFiMessageDelayed(Lde/telekom/epub/utils/wifi/WifiHandler;I)Lde/telekom/epub/utils/wifi/WifiHandler;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;

    goto :goto_0

    .line 2724
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lde/telekom/epub/utils/wifi/WiFiUtils;->sendWiFiMessageDelayed(Lde/telekom/epub/utils/wifi/WifiHandler;I)Lde/telekom/epub/utils/wifi/WifiHandler;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->wifiHandler:Lde/telekom/epub/utils/wifi/WifiHandler;

    .line 2726
    :goto_0
    sput-boolean v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->IS_READING_MODE:Z

    .line 2728
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTap2FlipEnabled:Z

    if-nez v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->isRCActive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2729
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerTap2FlipReceiver()V

    .line 2731
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerPagingButtonDeactivateTouchListener()V

    .line 2733
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->leftHandModeActivated:Z

    .line 2735
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initSensorManager()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 2825
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 2833
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onStart()V

    .line 2834
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->registerSyncReceiver()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 2842
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onStop()V

    .line 2843
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->unregisterSyncReceiver()V

    return-void
.end method

.method protected abstract onTriggeredPageTurn(Z)V
.end method

.method protected onWebviewLoadingComplete()V
    .locals 2

    .line 2443
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    if-eqz v0, :cond_0

    .line 2444
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getTocList()Ljava/util/List;

    move-result-object v0

    .line 2445
    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2458
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleUpdateOfSleepscreen()V

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    const/4 v0, 0x1

    .line 2851
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 3821
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->externalUriToBeOpenedAfterWlanIsReady:Landroid/net/Uri;

    if-eqz v0, :cond_0

    .line 3822
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLinkInBrowser(Landroid/net/Uri;)V

    const/4 v0, 0x0

    .line 3823
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->externalUriToBeOpenedAfterWlanIsReady:Landroid/net/Uri;

    :cond_0
    return-void
.end method

.method protected openExternalLink(Ljava/lang/String;)Z
    .locals 19

    move-object/from16 v15, p0

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 3723
    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 3724
    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "http"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "https"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 3725
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAdvertisingRedirectBase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v14, 0x1

    if-eqz v3, :cond_1

    .line 3726
    invoke-direct {v15, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->generateResellerUrl(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLinkInBrowser(Landroid/net/Uri;)V

    return v14

    .line 3728
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefReaderAlwaysOpenExternalLink()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 3729
    invoke-virtual {v15, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLinkInBrowser(Landroid/net/Uri;)V

    return v14

    .line 3734
    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x42

    if-le v3, v4, :cond_3

    .line 3735
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u2026"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3736
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    const v3, 0x7f0e05f3

    .line 3742
    invoke-virtual {v15, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0e05f2

    new-array v5, v14, [Ljava/lang/Object;

    aput-object v0, v5, v1

    .line 3743
    invoke-virtual {v15, v4, v5}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v0, 0x7f0e0180

    .line 3746
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const v0, 0x7f0e05f0

    .line 3747
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    const v0, 0x7f0e05f1

    .line 3748
    invoke-virtual {v15, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lde/telekom/epub/ui/activities/BasicViewerActivity$30;

    invoke-direct {v10, v15}, Lde/telekom/epub/ui/activities/BasicViewerActivity$30;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    new-instance v11, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;

    invoke-direct {v11, v15, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)V

    new-instance v12, Lde/telekom/epub/ui/activities/BasicViewerActivity$32;

    invoke-direct {v12, v15, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$32;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)V

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object v1, v3

    move-object v2, v4

    move-object v3, v5

    move-object v4, v6

    move-object v5, v7

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object v10, v12

    move v11, v13

    move/from16 v12, v16

    move/from16 v13, v17

    const/16 v16, 0x1

    move-object/from16 v14, v18

    .line 3740
    invoke-static/range {v0 .. v14}, Lde/telekom/epub/ui/dialog/DialogFactory;->createThreeButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 3774
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return v16

    :cond_4
    return v1
.end method

.method protected openExternalLinkInBrowser(Landroid/net/Uri;)V
    .locals 7

    .line 3799
    new-instance v4, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;

    invoke-direct {v4, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$33;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected abstract postHideMenu()V
.end method

.method protected abstract preShowMenu()V
.end method

.method public recycleCachedMergedBitmap()V
    .locals 1

    .line 1334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1335
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method

.method protected registerRmsdkErrorEventListener()V
    .locals 2

    .line 2865
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getRMEventHandler()Lde/telekom/epub/dom/rmsdk/RMEventHandler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mRMErrorListener:Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;

    invoke-virtual {v0, v1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler;->addErrorEventListener(Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMErrorEventListener;)V

    return-void
.end method

.method releaseWakeLock()V
    .locals 1

    .line 3506
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    .line 3507
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiLockManager;->releaseWifiLock()V

    const/4 v0, 0x0

    .line 3508
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncing:Z

    return-void
.end method

.method public abstract removeHighlight(IZ)V
.end method

.method public abstract removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
.end method

.method protected abstract setBookmarkForDeliverable()V
.end method

.method public abstract setLastTimeSurfaceFlingerActive(J)V
.end method

.method public setNavigating(Z)V
    .locals 0

    .line 1432
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigating:Z

    return-void
.end method

.method protected setTOCEnabled(Z)V
    .locals 1

    .line 2930
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTOCEnabled:Z

    .line 2931
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonTOC:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 2932
    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method setWakeLock()V
    .locals 5

    const/4 v0, 0x1

    .line 3492
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isSyncing:Z

    .line 3493
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/WakeLockManager;->isWakeLockHeld()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 3496
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    const-wide/32 v3, 0x15f90

    invoke-virtual {v1, v2, v0, v3, v4}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;IJ)V

    .line 3498
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiLockManager;->isWifiLockHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 3502
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/wifi/WifiLockManager;->acquireWifiLock(Ljava/lang/String;)V

    return-void
.end method

.method public showBackToFastpageTurn(Ljava/lang/String;I)V
    .locals 1

    .line 2938
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_0

    .line 2939
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showBackToInternalLinkLocationButton(Ljava/lang/String;I)V

    .line 2940
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected showBackToInternalLinkLocationButton(Ljava/lang/String;I)V
    .locals 5

    add-int/lit8 v0, p2, 0x1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 2964
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    const-string v3, "link: showing back button with backLocation %s and targetPage text %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2965
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocationTxt:Landroid/widget/TextView;

    new-array v3, v4, [Ljava/lang/Object;

    .line 2966
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v2

    const v0, 0x7f0e0609

    .line 2965
    invoke-virtual {p0, v0, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2967
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowBackButtonForInternalLink:Z

    .line 2969
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBackToInternalLinkLocation:Landroid/widget/LinearLayout;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$24;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$24;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected showFontDialog()V
    .locals 3

    .line 1340
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1341
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 1342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    if-nez v0, :cond_0

    .line 1343
    new-instance v0, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 1344
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v2

    invoke-direct {v0, p0, p0, v1, v2}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/FontSettingsDialogNG$FontChangeListener;Lde/telekom/epub/ui/utils/DocumentFontSettings;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    .line 1345
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x35

    .line 1346
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1347
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06031f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1348
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 1349
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    goto :goto_0

    .line 1353
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setSelectedSettings(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    .line 1355
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 1356
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1358
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->setStartScreenLocation(Ljava/lang/String;)V

    .line 1361
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fontSettingsDialog:Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/FontSettingsDialogNG;->show()V

    :cond_2
    return-void
.end method

.method public showForwardToFastpageTurn(Ljava/lang/String;I)V
    .locals 1

    .line 2946
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_0

    .line 2947
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showForwardToInternalLinkLocationButton(Ljava/lang/String;I)V

    .line 2948
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected showForwardToInternalLinkLocationButton(Ljava/lang/String;I)V
    .locals 5

    add-int/lit8 v0, p2, 0x1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 3004
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    const-string v3, "link: showing forward button with forwardLocation %s and targetPage text %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3005
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocationTxt:Landroid/widget/TextView;

    new-array v3, v4, [Ljava/lang/Object;

    .line 3006
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v2

    const v0, 0x7f0e060a

    .line 3005
    invoke-virtual {p0, v0, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3007
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->shouldShowForwardButtonForInternalLink:Z

    .line 3009
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonForwardToInternalLinkLocation:Landroid/widget/LinearLayout;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected showInBookLightDialog()V
    .locals 2

    .line 3843
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 3844
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    .line 3845
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 3846
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-nez v0, :cond_0

    .line 3847
    new-instance v0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getRequestedOrientation()I

    move-result v1

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    .line 3848
    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$zE_LwYRop8xxi-CQCf99U_QBjfw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$zE_LwYRop8xxi-CQCf99U_QBjfw;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3850
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3851
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->show()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "showInBookLightDialog() was skipped because dialog is already shown!"

    .line 3853
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public showLightToggleDialog(Landroid/content/Context;Z)V
    .locals 1

    .line 3837
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_0

    .line 3838
    invoke-super {p0, p1, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->showLightToggleDialog(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method protected showNavigationMenu()V
    .locals 4

    .line 3034
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3037
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenu:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3038
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationKeyboard:Lde/telekom/epub/ui/views/KeyboardView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    .line 3039
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationSeekbarArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3041
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sliderSeekbar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    if-nez v0, :cond_1

    .line 3042
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initPageSlider()V

    goto :goto_0

    .line 3044
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->adaptSeekBarSlider()V

    .line 3047
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackLocationString:Ljava/lang/String;

    .line 3048
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageNumber()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackPageNumber:I

    .line 3049
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButtonText:Landroid/widget/TextView;

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3050
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackButton:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3052
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardLocationString:Ljava/lang/String;

    .line 3053
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getCurrentPageNumber()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardPageNumber:I

    .line 3054
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButtonText:Landroid/widget/TextView;

    iget v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoBackPageNumber:I

    add-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3055
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationGoForwardButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3057
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isNavigationMenuVisible:Z

    .line 3058
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateChapterPosition()V

    .line 3059
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.action.OVERLAY_ATTACHED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method protected showRecommendations()V
    .locals 3

    .line 3071
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v0

    .line 3072
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$26;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 3084
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsEndlessReadModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    .line 3085
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(D)V

    goto :goto_0

    .line 3086
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mShouldShowRecommendation:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    if-nez v0, :cond_2

    .line 3087
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3088
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->initRecommendations()V

    const/4 v0, 0x1

    .line 3089
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isRecommendationScreenShown:Z

    .line 3090
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3091
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->pauseSensorManager()V

    .line 3093
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->fixOrientation()V

    :cond_2
    :goto_0
    return-void
.end method

.method public showSyncAndNavigationDialog(Ljava/lang/String;)V
    .locals 1

    .line 3629
    new-instance v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$29;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected toggleMenusVisibility()V
    .locals 2

    .line 3190
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3197
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->preShowMenu()V

    .line 3198
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuVisible()V

    .line 3199
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showNavigationMenu()V

    goto :goto_1

    .line 3191
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 3192
    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    .line 3194
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 3195
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->postHideMenu()V

    :goto_1
    return-void
.end method

.method protected updateChapterPosition()V
    .locals 13

    .line 3250
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTOCEnabled:Z

    if-eqz v0, :cond_c

    .line 3251
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isReadium:Z

    const v1, 0x7f0e0618

    const v2, 0x7f0e0617

    const v3, 0x7f0e0616

    const v4, 0x7f0e0614

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v0, :cond_5

    .line 3253
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTitle()Ljava/lang/String;

    move-result-object v8

    .line 3254
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTocListIndex()I

    move-result v9

    iput v9, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentTocIndex:I

    .line 3255
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPreviousChapter()I

    move-result v9

    iput v9, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->previousChapter:I

    .line 3256
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getNextChapter()I

    move-result v9

    iput v9, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->nextChapter:I

    if-eqz v8, :cond_4

    .line 3258
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    .line 3259
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    if-nez v5, :cond_0

    .line 3260
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    .line 3262
    :cond_0
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    new-array v5, v7, [Ljava/lang/Object;

    aput-object v8, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 3264
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v5, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 3265
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 3268
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    if-nez v4, :cond_1

    .line 3269
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    .line 3271
    :cond_1
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getRemainingPages()I

    move-result v0

    if-nez v0, :cond_2

    .line 3274
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    if-ne v0, v7, :cond_3

    .line 3276
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 3278
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v6

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 3280
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterPosition:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 3283
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_1
    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 3286
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateNavigationButtonVisibility(D)V

    goto/16 :goto_5

    .line 3287
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_c

    .line 3288
    invoke-interface {v0, v7}, Lde/telekom/epub/dom/interfaces/Document;->getTocEntryCurrent(Z)Lde/telekom/epub/business/beans/BeanTocEntry;

    move-result-object v0

    .line 3289
    iget-object v8, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v8, v6}, Lde/telekom/epub/dom/interfaces/Document;->getTocPageNext(Z)D

    move-result-wide v8

    .line 3290
    iget-object v10, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v10}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v10

    if-eqz v10, :cond_6

    .line 3293
    invoke-interface {v10}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v11

    goto :goto_2

    .line 3295
    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v11

    :goto_2
    if-eqz v0, :cond_b

    if-eqz v10, :cond_b

    .line 3298
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    if-nez v5, :cond_7

    .line 3299
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    .line 3301
    :cond_7
    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    if-nez v4, :cond_8

    .line 3302
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    .line 3304
    :cond_8
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterDescriptionFormat:Ljava/lang/String;

    new-array v4, v7, [Ljava/lang/Object;

    .line 3305
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v6

    .line 3304
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 3306
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    sub-double/2addr v8, v11

    .line 3307
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v0, v3

    if-nez v0, :cond_9

    .line 3310
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_9
    if-ne v0, v7, :cond_a

    .line 3312
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 3314
    :cond_a
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationMenuChapterPositionInfoFormat:Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v6

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 3316
    :goto_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterPosition:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 3317
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_4

    .line 3319
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->chapterBarDescription:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 3321
    :goto_4
    invoke-direct {p0, v11, v12}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateNavigationButtonVisibility(D)V

    :cond_c
    :goto_5
    return-void
.end method

.method protected updateCoverIfNecessary(Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 13

    .line 3363
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3364
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_0

    return-void

    .line 3367
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 3368
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentPageWidth()D

    move-result-wide v0

    double-to-int v10, v0

    .line 3369
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentPageHeight()D

    move-result-wide v0

    double-to-int v11, v0

    .line 3370
    new-instance v0, Lde/telekom/epub/dom/Tile;

    const-wide/16 v3, 0x0

    const/16 v5, 0x3e8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v12}, Lde/telekom/epub/dom/Tile;-><init>(DIIIIIIIZ)V

    .line 3371
    new-instance v1, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {v1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    const/4 v2, 0x0

    .line 3372
    invoke-interface {p1, v2}, Lde/telekom/epub/dom/interfaces/Document;->showPageNumbers(Z)V

    .line 3373
    new-instance v3, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    const-class v4, Landroid/graphics/Bitmap;

    invoke-direct {v3, v4, v1, p1, v0}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 3376
    :try_start_0
    invoke-virtual {v3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    .line 3377
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    const/4 v0, 0x0

    .line 3378
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0, v1, v2, p1}, Lde/telekom/epub/business/ContentFacade;->updateDeliverableCover(Lde/telekom/epub/business/listener/BusinessServiceListener;Lde/telekom/epub/business/beans/BeanDeliverable;ZLandroid/graphics/Bitmap;)Lde/telekom/epub/business/BusinessCall;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 3380
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public updateDeliverableAfterSyncOnWakeUp()V
    .locals 2

    .line 2160
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 2161
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->getDogearsByDeliverable(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDogears(Ljava/util/List;)V

    .line 2162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v1, :cond_0

    .line 2163
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->updateDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 2164
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result v0

    const/4 v1, 0x0

    .line 2165
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    .line 2167
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz v0, :cond_1

    .line 2168
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->reloadHighlightsAfterSyncOnWakeup()V

    :cond_1
    return-void
.end method

.method protected updateDeliverableMetadata()V
    .locals 8

    .line 3390
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 3393
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "callin update Metadata with: %s "

    invoke-static {v0, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3394
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setBookmarkForDeliverable()V

    .line 3395
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 3396
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v4, v5}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastReadDate(J)V

    .line 3397
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDirty(Z)V

    .line 3399
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    .line 3400
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v2

    const/4 v6, -0x1

    if-eq v0, v6, :cond_1

    if-eq v2, v6, :cond_1

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 3403
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setProgress(F)V

    goto :goto_0

    .line 3405
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setProgress(F)V

    .line 3408
    :goto_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 3409
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v2

    const-string v6, "bookmarkPosition"

    invoke-virtual {v0, v6, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    new-array v1, v1, [Ljava/lang/Object;

    .line 3410
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "TableDeliverable.BOOKMARK_POSITION:= %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3411
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastReadingDate"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 3412
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "currentPage"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3413
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pageCount"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3414
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "progress"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 3415
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDirty()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "bookmark_dirty"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 3416
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastScreenOrientation()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "screenOrientation"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3417
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v2, :cond_7

    .line 3418
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 3419
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 3420
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v2

    .line 3421
    invoke-virtual {v2}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v2

    .line 3420
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "fontSize"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3423
    :cond_3
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 3424
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v2

    .line 3425
    invoke-virtual {v2}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fontType"

    .line 3424
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 3427
    :cond_4
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 3429
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v2

    .line 3428
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "fontLineheight"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 3431
    :cond_5
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 3432
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v2

    .line 3433
    invoke-virtual {v2}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "textAlignType"

    .line 3432
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 3435
    :cond_6
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 3436
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    .line 3437
    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FrameSizeType;->toDp()I

    move-result v1

    .line 3436
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "textFrameSize"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 3440
    :cond_7
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    .line 3441
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Landroid/content/ContentValues;J)I

    return-void
.end method

.method protected abstract updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
.end method
