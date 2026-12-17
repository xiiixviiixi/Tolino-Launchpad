.class public Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$WebViewTouchListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorActionListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserChromeClient;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;,
        Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;
    }
.end annotation


# static fields
.field private static final ACCEPTED_URI_SCHEMA:Ljava/util/regex/Pattern;

.field private static ACTUAL_URL:Ljava/lang/String; = null

.field public static final CAPTIVE_PORTAL_HOMEPAGE:Ljava/lang/String; = "http://www.google.com/#captivePortal"

.field private static final GOOGLE_SEARCH_SOURCE_SUGGEST:Ljava/lang/String; = "browser-suggest"

.field private static final GOOGLE_SEARCH_SOURCE_UNKNOWN:Ljava/lang/String; = "unknown"

.field private static final HOMEPAGE:Ljava/lang/String; = "http://www.google.de"

.field private static final HOTSPOT_T_MOBILE_NET_URL:Ljava/lang/String; = "hotspot.t-mobile.net"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final QUERY_PLACE_HOLDER:Ljava/lang/String; = "%s"

.field private static final REQUEST_CODE_ACTION_AFTER_DOWNLOAD:I = 0x2

.field private static final REQUEST_CODE_BOOKMARK_SELECTION:I = 0x1

.field public static final RESULT_CLOSE_BROWSER:I = 0xb

.field public static final RESULT_GO_BACK_TO_BROWSER:I = 0xa

.field private static final TIME_TO_SHOW_HOMEPAGE_AGAIN:J = 0x493e0L

.field private static lastBrowserOpening:J

.field private static mWebViewGoBackBecauseOfDownload:Z


# instance fields
.field apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

.field private bookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation
.end field

.field private bookmarksButton:Landroid/widget/TextView;

.field private isBookmarked:Z

.field private isHotSpot:Z

.field private isLoading:Z

.field private isUserLoggedIn:Z

.field private lastDownloadTimestamp:J

.field private mBackButton:Landroid/view/View;

.field private mForwardButton:Landroid/view/View;

.field private mHasError:Z

.field private mHorizontalProgress:Landroid/widget/ProgressBar;

.field private mStartDownload:Z

.field private mStartShop:Z

.field private mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

.field private mUrlFieldActionDeleteButton:Landroid/widget/FrameLayout;

.field private mUrlFieldActionReloadButton:Landroid/widget/FrameLayout;

.field private mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

.field private mWebViewContainer:Landroid/widget/FrameLayout;

.field private rotationButton:Landroid/view/View;

.field private rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

.field private skipResumeInitialization:Z

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private urlOnWifiRequest:Ljava/lang/String;

.field private userHasClearedInput:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "(?i)((?:http|https|file):\\/\\/|(?:inline|data|about|javascript):)(.*)"

    .line 990
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACCEPTED_URI_SCHEMA:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    .line 998
    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1006
    sput-wide v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastBrowserOpening:J

    .line 1008
    const-class v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1022
    sput-boolean v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewGoBackBecauseOfDownload:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 97
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    .line 99
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    const/4 v0, 0x0

    .line 987
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartShop:Z

    .line 988
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartDownload:Z

    .line 989
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHasError:Z

    .line 1010
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isHotSpot:Z

    .line 1011
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isLoading:Z

    const-wide/16 v1, 0x0

    .line 1012
    iput-wide v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastDownloadTimestamp:J

    const/4 v1, 0x0

    .line 1024
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarks:Ljava/util/List;

    .line 1030
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    .line 1031
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isBookmarked:Z

    .line 1032
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/TextView;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarksButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/dialog/RotationDialog;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/dialog/RotationDialog;)Lde/telekom/epub/ui/dialog/RotationDialog;
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    return-object p1
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->checkButtonState()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->triggerLoadCurrentUrl()V

    return-void
.end method

.method static synthetic access$1300()Ljava/lang/String;
    .locals 1

    .line 97
    sget-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isLoading:Z

    return p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isLoading:Z

    return p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setBookmarkState(Z)V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Ljava/util/List;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarks:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isBookmarked:Z

    return p0
.end method

.method static synthetic access$1800()Ljava/lang/String;
    .locals 1

    .line 97
    sget-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1802(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 97
    sput-object p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Z
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isPageBookmarked(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlFieldActionReloadButton:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isHotSpot:Z

    return p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isHotSpot:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isUserLoggedIn:Z

    return p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartShop:Z

    return p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartShop:Z

    return p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartDownload:Z

    return p0
.end method

.method static synthetic access$2402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartDownload:Z

    return p1
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHasError:Z

    return p0
.end method

.method static synthetic access$2502(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHasError:Z

    return p1
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->updateTitleBarForNewLoad(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2702(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->urlOnWifiRequest:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V
    .locals 0

    .line 97
    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->tryConnectWifi(ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlFieldActionDeleteButton:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->downloadFileWithoutDownloadListener(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3102(Z)Z
    .locals 0

    .line 97
    sput-boolean p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewGoBackBecauseOfDownload:Z

    return p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->downloadFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    return p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    return p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->fixUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;
    .locals 0

    .line 97
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    return-object p0
.end method

.method private checkButtonState()V
    .locals 4

    .line 1044
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->canGoBack()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1045
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1046
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->canGoForward()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 1047
    sget-boolean v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewGoBackBecauseOfDownload:Z

    if-eqz v0, :cond_1

    .line 1049
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 1050
    sput-boolean v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewGoBackBecauseOfDownload:Z

    .line 1052
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    :cond_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1053
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 1054
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private downloadFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1081
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v3, 0x1

    aput-object p2, v1, v3

    const-string v4, "downloadFile: %s, mimeType: %s"

    .line 1058
    invoke-static {v4, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1059
    iget-wide v4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastDownloadTimestamp:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-eqz v1, :cond_0

    const-wide/16 v6, 0x1388

    add-long/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-gez v1, :cond_4

    .line 1060
    :cond_0
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartDownload:Z

    .line 1062
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v1, p1}, Lde/telekom/epub/utils/TolinoCookieManager;->getCookieForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Using session cookie for download."

    .line 1064
    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1067
    :cond_1
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1068
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v2, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v1, :cond_2

    .line 1069
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "de.telekom.epub.intent.EXTRA_COOKIE_HEADER_VALUE"

    .line 1070
    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2
    if-eqz p3, :cond_3

    .line 1072
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "de.telekom.epub.intent.EXTRA_CONTENT_DISPOSITION_HEADER_VALUE"

    .line 1073
    invoke-virtual {v2, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1075
    :cond_3
    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1076
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastDownloadTimestamp:J

    :cond_4
    return-void
.end method

.method private downloadFileWithoutDownloadListener(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string v2, "downloadFileWithoutDownloadListener: %s, mimeType: %s"

    .line 1086
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1087
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 1088
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TolinoWebView;->setVisibility(I)V

    .line 1089
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->goBack()V

    .line 1090
    sput-boolean v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewGoBackBecauseOfDownload:Z

    .line 1091
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    .line 1092
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->downloadFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private findCommonViews()V
    .locals 4

    const v0, 0x7f0804ba

    .line 1097
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    const v0, 0x7f080157

    .line 1098
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomEditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    .line 1099
    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorActionListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorActionListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomEditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1100
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomEditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlOnEditorFocusChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomEditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomEditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1112
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    const v1, 0x7f080155

    .line 1113
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlFieldActionDeleteButton:Landroid/widget/FrameLayout;

    .line 1114
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080156

    .line 1115
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlFieldActionReloadButton:Landroid/widget/FrameLayout;

    .line 1116
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080114

    .line 1118
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    .line 1119
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1120
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mBackButton:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x7f080345

    .line 1121
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    .line 1122
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1123
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mForwardButton:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setEnabled(Z)V

    const v1, 0x7f080144

    .line 1125
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarksButton:Landroid/widget/TextView;

    .line 1126
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1127
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarksButton:Landroid/widget/TextView;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;

    invoke-direct {v3, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BookmarkLongClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const v1, 0x7f080145

    .line 1129
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationButton:Landroid/view/View;

    .line 1130
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1131
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationButton:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1133
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->rotationButton:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080146

    .line 1135
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1136
    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private fixUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/16 v0, 0x3a

    .line 1157
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    .line 1160
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1161
    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1164
    :cond_0
    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    and-int/2addr v2, v4

    add-int/lit8 v4, v0, -0x1

    if-ne v3, v4, :cond_1

    if-nez v2, :cond_1

    .line 1166
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const-string v0, "http://"

    .line 1169
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3

    :cond_3
    const-string v0, "http:"

    .line 1172
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "https:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_4
    const-string v0, "http:/"

    .line 1173
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "https:/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    const-string v0, ":"

    const-string v1, "://"

    .line 1176
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_6
    :goto_2
    const-string v0, "/"

    const-string v1, "//"

    .line 1174
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_7
    :goto_3
    return-object p1
.end method

.method private getUrlDataFromIntent(Landroid/content/Intent;)Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 1196
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    .line 1197
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1198
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    const-string v2, "http"

    .line 1199
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "com.android.browser.headers"

    .line 1200
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 1201
    invoke-virtual {v2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 1202
    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1203
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1204
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1205
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1206
    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v0, v3

    goto :goto_2

    :cond_1
    const-string v2, "android.intent.action.SEARCH"

    .line 1210
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "android.intent.action.MEDIA_SEARCH"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "android.intent.action.WEB_SEARCH"

    .line 1211
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_2
    const-string v1, "query"

    .line 1212
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1214
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->fixUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1215
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "&source=android-browser-suggest&"

    .line 1217
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "app_data"

    .line 1219
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_3

    const-string v4, "source"

    .line 1221
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v0

    .line 1223
    :goto_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v3, "unknown"

    .line 1226
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "&source=android-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    const-string v1, ""

    .line 1231
    :cond_6
    :goto_2
    new-instance v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-direct {v2, v1, v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;-><init>(Ljava/lang/String;Ljava/util/Map;Landroid/content/Intent;)V

    return-object v2
.end method

.method private initWebView()V
    .locals 7

    const v0, 0x7f080147

    .line 1236
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewContainer:Landroid/widget/FrameLayout;

    .line 1237
    new-instance v0, Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/TolinoWebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    .line 1238
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1240
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 1241
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/Object;

    .line 1242
    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0}, Landroid/webkit/WebSettings;->getTextZoom()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    const-string v4, "UserAgent:%s  TextZoom:%s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1244
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserChromeClient;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserChromeClient;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1245
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$WebViewTouchListener;

    const/4 v6, 0x0

    invoke-direct {v4, p0, v6}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$WebViewTouchListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1246
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    invoke-direct {v4, p0, v6}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1247
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;

    invoke-direct {v4, p0, v6}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$FileDownloadListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 1248
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v4, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1249
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TolinoWebView;->requestFocus()Z

    .line 1250
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TolinoWebView;->clearView()V

    .line 1251
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 1252
    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    .line 1253
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 1254
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->clearHistory()V

    .line 1255
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TolinoWebView;->clearCache(Z)V

    .line 1257
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1258
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 1260
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    const-string v4, "storage"

    invoke-virtual {v1, v3, v4}, Lde/telekom/epub/ui/views/TolinoWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1261
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    const-string v3, "searchBoxJavaBridge_"

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TolinoWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 1264
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 1265
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 1266
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->checkButtonState()V

    return-void
.end method

.method private isPageBookmarked(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 416
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 420
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarks:Ljava/util/List;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 421
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 422
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method private killWebView()V
    .locals 3

    .line 1270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1271
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1272
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TolinoWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1273
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TolinoWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1274
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TolinoWebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1275
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TolinoWebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1276
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->clearHistory()V

    .line 1277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TolinoWebView;->clearCache(Z)V

    .line 1278
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    const-string v2, "about:blank"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TolinoWebView;->loadUrl(Ljava/lang/String;)V

    .line 1279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->removeAllViews()V

    .line 1280
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->destroyDrawingCache()V

    .line 1281
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->destroy()V

    .line 1282
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    :cond_0
    return-void
.end method

.method private loadUrl(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v2, "load url:  %s"

    .line 1296
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 1297
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "FILE://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1298
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlBrowserSearchPage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "%s"

    invoke-static {p1, v0, v2}, Landroid/webkit/URLUtil;->composeSearchUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1300
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHasError:Z

    if-eqz p1, :cond_1

    .line 1302
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->updateTitleBarForNewLoad(Ljava/lang/String;)V

    .line 1303
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TolinoWebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private restoreLastUsedOrientation()V
    .locals 2

    .line 1334
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1336
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLastScreenOrientationBrowser()I

    move-result v0

    .line 1337
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_0

    .line 1338
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method private setBookmarkIcon(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const p1, 0x7f0e02f2

    goto :goto_0

    :cond_0
    const p1, 0x7f0e02f0

    .line 1152
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->bookmarksButton:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private setBookmarkState(Z)V
    .locals 0

    .line 433
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isBookmarked:Z

    .line 434
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setBookmarkIcon(Z)V

    return-void
.end method

.method private setDisplayTitle(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1502
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomEditText;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1503
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomEditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private smartUrlFilter(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    .line 1572
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private triggerLoadCurrentUrl()V
    .locals 3

    const/4 v0, 0x0

    .line 824
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    .line 825
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomEditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->fixUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 826
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->loadUrl(Ljava/lang/String;)V

    const-string v0, "input_method"

    .line 827
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 828
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomEditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private updateTitleBarForNewLoad(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1587
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setUrlTitle(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1588
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->progressChanged(I)V

    return-void
.end method


# virtual methods
.method public getDomain(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    .line 125
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 127
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    const-string v1, "www[0-9]*\\."

    .line 128
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 131
    :catch_0
    sget-object p1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Exception while parsing URL"

    invoke-static {p1, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080143

    return v0
.end method

.method public hideProgressDialog()V
    .locals 0

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    .line 834
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 835
    sget-object v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "onActivityResult actualURL %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const/16 v1, 0xb

    if-eq p2, v1, :cond_0

    .line 840
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->canGoBack()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 841
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    .line 842
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->goBack()V

    goto :goto_0

    .line 846
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->finish()V

    return-void

    :cond_1
    :goto_0
    if-eqz p3, :cond_3

    .line 851
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    .line 852
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p3

    if-eqz p3, :cond_2

    const-string v1, "de.telekom.epub.intent.EXTRA_BOOKMARK_BROWSER_ACTIVITY_CHANGED_DATA"

    .line 853
    invoke-virtual {p3, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 854
    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    new-array v2, v3, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_2
    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    .line 857
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    if-eqz p3, :cond_3

    const-string p1, "com.telekom.epub.application.EXTRA_BOOKMARK_BROWSER_ACTIVITY_URL"

    .line 859
    invoke-virtual {p3, p1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 860
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    .line 861
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setBookmarkState(Z)V

    .line 862
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->loadUrl(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onCreate"

    .line 1313
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1314
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 1315
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->enableHomeButton()V

    .line 1316
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->restoreLastUsedOrientation()V

    .line 1318
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastBrowserOpening:J

    const-wide/32 v5, 0x493e0

    add-long/2addr v3, v5

    cmp-long p1, v1, v3

    if-lez p1, :cond_0

    .line 1319
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlBrowserStartPage()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    .line 1322
    :cond_0
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0041

    .line 1324
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setContentView(I)V

    .line 1325
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    .line 1326
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findCommonViews()V

    .line 1327
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->initWebView()V

    const/4 p1, 0x1

    .line 1329
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->showProgressDialog(ZZ)V

    .line 1330
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->lastBrowserOpening:J

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 1360
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->killWebView()V

    .line 1368
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onPause"

    .line 1349
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x1

    .line 1350
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    .line 1351
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 1352
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->onPause()V

    .line 1353
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v1}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 1354
    sput-boolean v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isDuringWalledGardenLogin:Z

    .line 1355
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onProgressDialogCancel()"

    .line 1377
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1378
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    return-void
.end method

.method protected onResume()V
    .locals 5

    .line 1387
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->onResume()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 1388
    sget-object v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onResume actualURL %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1389
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 1390
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 1391
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 1392
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getUrlDataFromIntent(Landroid/content/Intent;)Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    move-result-object v0

    .line 1393
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;->mUrl:Ljava/lang/String;

    const-string v3, "http://www.google.com/#captivePortal"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1394
    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    .line 1414
    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$3;->start()V

    .line 1416
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TolinoWebView;->requestFocus()Z

    .line 1417
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartShop:Z

    .line 1418
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mStartDownload:Z

    .line 1419
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    if-eqz v1, :cond_1

    .line 1420
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->skipResumeInitialization:Z

    return-void

    .line 1423
    :cond_1
    sget-object v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const-string v4, "hotspot.t-mobile.net"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1424
    sput-object v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    .line 1426
    :cond_2
    sget-object v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1427
    :cond_3
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1428
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlBrowserStartPage()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 1429
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    const-string v0, "http://www.google.de"

    .line 1430
    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    goto :goto_0

    .line 1433
    :cond_5
    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;->mUrl:Ljava/lang/String;

    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    .line 1437
    :cond_6
    :goto_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isUserLoggedIn:Z

    .line 1439
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1440
    sget-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->urlOnWifiRequest:Ljava/lang/String;

    .line 1441
    new-instance v0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    .line 1442
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->hideProgressDialog()V

    goto :goto_1

    .line 1444
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mUrlEditText:Lde/telekom/epub/ui/views/TelekomEditText;

    sget-object v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 1445
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    new-array v1, v2, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 1447
    :goto_1
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;

    invoke-direct {v0, p0, v3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V

    new-array v1, v2, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$InitBookmarksAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 1456
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 2

    .line 1465
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->urlOnWifiRequest:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1466
    sput-object v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACTUAL_URL:Ljava/lang/String;

    .line 1467
    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlData;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserLeaveHotspotIfHasNoRefreshTokenAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/4 v0, 0x0

    .line 1468
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->urlOnWifiRequest:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method progressChanged(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 1474
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "progressChanged(%s)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 1478
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->userHasClearedInput:Z

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    .line 1479
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mWebView:Lde/telekom/epub/ui/views/TolinoWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TolinoWebView;->stopLoading()V

    .line 1480
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    .line 1481
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1484
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    if-eq p1, v0, :cond_3

    .line 1485
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_3

    if-nez p1, :cond_2

    .line 1487
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void

    .line 1491
    :cond_2
    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    if-eq p1, v0, :cond_3

    .line 1492
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1493
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_3
    return-void
.end method

.method setUrlTitle(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1518
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->setDisplayTitle(Ljava/lang/String;)V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;)V
    .locals 3

    .line 1524
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1525
    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    invoke-static {p1, p0, v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1527
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1528
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 1531
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showProgressDialog(ZZ)V
    .locals 0

    return-void
.end method

.method public showProgressDialog(ZZZ)V
    .locals 0

    return-void
.end method

.method smartUrlFilter(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1545
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x20

    .line 1546
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1548
    :goto_0
    sget-object v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->ACCEPTED_URI_SCHEMA:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 1549
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1551
    invoke-virtual {v2, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 1552
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 1553
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1554
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    if-eqz v0, :cond_2

    const-string v0, " "

    const-string v1, "%20"

    .line 1557
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1

    :cond_3
    if-nez v0, :cond_4

    .line 1562
    sget-object v0, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1563
    invoke-static {p1}, Landroid/webkit/URLUtil;->guessUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1566
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlBrowserSearchPage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "%s"

    invoke-static {p1, v0, v1}, Landroid/webkit/URLUtil;->composeSearchUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
