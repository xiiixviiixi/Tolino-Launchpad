.class public Lde/telekom/epub/ui/activities/SearchActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "SearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;,
        Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;,
        Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;,
        Lde/telekom/epub/ui/activities/SearchActivity$SearchController;,
        Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;,
        Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;,
        Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListenerAfterDisconnect;,
        Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;,
        Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;
    }
.end annotation


# static fields
.field public static final INTENT_EXTRA_OPEN_WEB_SEARCH:Ljava/lang/String; = "de.telekom.epub.ui.acitvities.searchActivity.openWebSearch"

.field public static final INTENT_EXTRA_OPEN_WEB_SEARCH_SEARCH_REQUEST:Ljava/lang/String; = "de.telekom.epub.ui.acitvities.searchActivity.searchString"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static mSearchIsLeft:Z

.field private static numberOfListElements:I


# instance fields
.field private emptyNoContentViewText:Ljava/lang/String;

.field private inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

.field private lastUsedSearchText:Ljava/lang/String;

.field private localSearchCallBean:Lde/telekom/epub/business/BusinessCall;

.field private localSearchListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

.field private localSearchResultAdapter:Lde/telekom/epub/ui/adapter/SearchListAdapter;

.field private localSearchResultArea:Landroid/widget/RelativeLayout;

.field private localSearchResultObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;"
        }
    .end annotation
.end field

.field private mBibSearchRunning:Z

.field private mShopSearchRunning:Z

.field private mWebViewHasConnectionError:Z

.field private pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

.field private searchInputField:Landroid/widget/EditText;

.field private shopSearchActive:Z

.field private startSearchInputButton:Landroid/view/View;

.field private tabLocalSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private tabShopSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private webView:Landroid/webkit/WebView;

.field private webViewArea:Landroid/widget/RelativeLayout;

.field private webViewEmptyTextView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 555
    const-class v0, Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 574
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->shopSearchActive:Z

    .line 581
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mWebViewHasConnectionError:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 69
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->showRightSearchResults()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/SearchActivity;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mWebViewHasConnectionError:Z

    return p0
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mWebViewHasConnectionError:Z

    return p1
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/TextView;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewEmptyTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->shopSearchActive:Z

    return p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->shopSearchActive:Z

    return p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/SearchActivity;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mShopSearchRunning:Z

    return p0
.end method

.method static synthetic access$1502(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mShopSearchRunning:Z

    return p1
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/SearchActivity;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mBibSearchRunning:Z

    return p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mBibSearchRunning:Z

    return p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initSearchResultBibliothekList()V

    return-void
.end method

.method static synthetic access$1800()Z
    .locals 1

    .line 69
    sget-boolean v0, Lde/telekom/epub/ui/activities/SearchActivity;->mSearchIsLeft:Z

    return v0
.end method

.method static synthetic access$1802(Z)Z
    .locals 0

    .line 69
    sput-boolean p0, Lde/telekom/epub/ui/activities/SearchActivity;->mSearchIsLeft:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/view/inputmethod/InputMethodManager;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->startSearch(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/adapter/SearchListAdapter;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultAdapter:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/lang/String;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->emptyNoContentViewText:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/util/List;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultObjects:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultObjects:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/SearchActivity;)Ljava/lang/String;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewArea:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabShopSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/SearchActivity;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 69
    iget-object p0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabLocalSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method private checkShowingDebugSettingsButton()V
    .locals 2

    .line 1029
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isDebugDialogQuickAccessButtonEnabled()Z

    move-result v0

    const v1, 0x7f08053f

    .line 1030
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 1031
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method private initCommonViews()V
    .locals 2

    .line 601
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initCommonViews"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f08053e

    .line 602
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 603
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$1;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initInputFieldViews()V

    .line 611
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initTabLocalSearch()V

    .line 612
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initTabShopSearch()V

    .line 613
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initOpenDebugButton()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f08053b

    .line 595
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 596
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/SearchActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initInputFieldViews()V
    .locals 3

    const v0, 0x7f0800ed

    .line 618
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    .line 619
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/SearchActivity$SearchInputFieldOnClickListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 620
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 621
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 623
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setLongClickable(Z)V

    .line 624
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$2;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const v0, 0x7f0800ec

    .line 636
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 637
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/SearchActivity$DeleteInputButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800eb

    .line 638
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->startSearchInputButton:Landroid/view/View;

    .line 639
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$3;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initOpenDebugButton()V
    .locals 2

    const v0, 0x7f08053f

    .line 1013
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1014
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$9;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initSearchResultBibliothekList()V
    .locals 4

    .line 650
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initSearchResultBibliothekList"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->showRightSearchResults()V

    .line 652
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 653
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabLocalSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f0e042c

    .line 654
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 656
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setEnabled(Z)V

    if-nez v0, :cond_0

    .line 659
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    const v1, 0x7f0e042f

    .line 660
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    goto :goto_0

    .line 662
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 663
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 665
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$4;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 685
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    .line 686
    new-instance v0, Lde/telekom/epub/ui/activities/SearchActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/SearchActivity$5;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    .line 692
    new-instance v1, Lde/telekom/epub/ui/adapter/SearchListAdapter;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultObjects:Ljava/util/List;

    invoke-direct {v1, p0, v2, v0}, Lde/telekom/epub/ui/adapter/SearchListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/adapter/SearchListAdapter$OnOpenReaderCallback;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultAdapter:Lde/telekom/epub/ui/adapter/SearchListAdapter;

    .line 693
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    sget v2, Lde/telekom/epub/ui/activities/SearchActivity;->numberOfListElements:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 695
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 696
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->getRootViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    :cond_1
    return-void
.end method

.method private initShopWebView()V
    .locals 5

    .line 770
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initShopWebView"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 771
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 772
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v1

    .line 774
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 775
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    .line 776
    sget-object v1, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User Agent: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v1, 0x1

    .line 779
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 781
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 783
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    const/4 v3, 0x2

    .line 784
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 787
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 788
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 789
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 790
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 791
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setLongClickable(Z)V

    .line 792
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    const-string v3, "searchController"

    invoke-virtual {v0, v1, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 793
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method private initTabLocalSearch()V
    .locals 2

    const v0, 0x7f08053d

    .line 705
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabLocalSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x1

    .line 706
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabLocalSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$6;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080540

    .line 717
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e6

    .line 719
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    const v0, 0x7f0e042a

    .line 720
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->emptyNoContentViewText:Ljava/lang/String;

    .line 721
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 722
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->clearPaging()V

    .line 723
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->pagingViewLocalSearch:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$7;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method private initTabShopSearch()V
    .locals 2

    const v0, 0x7f080541

    .line 740
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabShopSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 741
    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$8;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080543

    .line 758
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f080542

    .line 759
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    .line 760
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f080544

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewEmptyTextView:Landroid/widget/TextView;

    .line 761
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initShopWebView()V

    const/4 v0, 0x0

    .line 762
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 763
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabShopSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private requestInputFieldFocus()V
    .locals 3

    .line 935
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "requestInputFieldFocus"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 936
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 937
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private showRightSearchResults()V
    .locals 5

    .line 943
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "showRightSearchResults"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 944
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->shopSearchActive:Z

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 945
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 946
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 951
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 952
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewEmptyTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 947
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewEmptyTextView:Landroid/widget/TextView;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/SearchActivity;->emptyNoContentViewText:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 948
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewEmptyTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 949
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 954
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 955
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mShopSearchRunning:Z

    if-eqz v0, :cond_4

    .line 956
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    goto :goto_2

    .line 959
    :cond_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mBibSearchRunning:Z

    if-eqz v0, :cond_3

    .line 960
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    .line 962
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->webViewArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 963
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchResultArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private startSearch(Ljava/lang/String;)V
    .locals 10

    .line 969
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "startSearch"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 970
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 971
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    .line 973
    invoke-static {p1}, Lde/telekom/epub/debug/DebugOptionsActivity;->checkOpenDebugCode(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 988
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchCallBean:Lde/telekom/epub/business/BusinessCall;

    if-eqz v0, :cond_0

    .line 989
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->servicekillCall(Lde/telekom/epub/business/BusinessCall;)V

    .line 991
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    if-nez v0, :cond_1

    .line 992
    new-instance v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    .line 994
    :cond_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mBibSearchRunning:Z

    .line 995
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mShopSearchRunning:Z

    .line 996
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    .line 999
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;)V

    invoke-static {p1, v0, v1}, Lde/telekom/epub/business/DataFacade;->searchMetaDataBy(Ljava/lang/String;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->localSearchCallBean:Lde/telekom/epub/business/BusinessCall;

    .line 1002
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 1003
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1006
    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/SearchActivity;->isConfigLoaded:Z

    const/4 v6, 0x0

    .line 1007
    new-instance v7, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;

    invoke-direct {v7, p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V

    const/4 v8, 0x0

    iget-boolean v9, p0, Lde/telekom/epub/ui/activities/SearchActivity;->shopSearchActive:Z

    move-object v3, p0

    move v4, v5

    invoke-virtual/range {v3 .. v9}, Lde/telekom/epub/ui/activities/SearchActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    goto :goto_0

    .line 976
    :cond_2
    invoke-static {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->startWithFullOptions(Landroid/content/Context;)V

    return-void

    .line 980
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/debug/DebugOptionsActivity;->startWithMinimalOptions(Landroid/content/Context;)V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 0

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08053a

    return v0
.end method

.method protected getSelectedItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 800
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 801
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    .line 802
    sget-object p1, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onCreate start"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 803
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090026

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/SearchActivity;->numberOfListElements:I

    const p1, 0x7f0b0112

    .line 805
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->setContentView(I)V

    .line 806
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initCommonViews()V

    .line 807
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->initContextMenu()V

    const-string p1, "input_method"

    .line 809
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    .line 810
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "de.telekom.epub.ui.acitvities.searchActivity.openWebSearch"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 811
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 812
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate shouldOpenWebSearch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz p1, :cond_2

    .line 815
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tabShopSearchTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->performClick()Z

    .line 816
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "de.telekom.epub.ui.acitvities.searchActivity.searchString"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 818
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 819
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->startSearchInputButton:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 821
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->requestInputFieldFocus()V

    goto :goto_0

    .line 824
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->requestInputFieldFocus()V

    .line 826
    :goto_0
    sget-object p1, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onCreate finish"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onDataChanged()V
    .locals 2

    .line 833
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDataChanged"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 834
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 835
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->startSearch(Ljava/lang/String;)V

    .line 837
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 846
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 847
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onKeyUp"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/16 v0, 0x42

    if-eq p1, v0, :cond_1

    const/16 v0, 0x54

    if-ne p1, v0, :cond_2

    .line 850
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 851
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->startSearch(Ljava/lang/String;)V

    .line 853
    :cond_2
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 3

    .line 862
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 863
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    .line 864
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 865
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 866
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 912
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    .line 913
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 914
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 915
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->alertOptionalUpdateIfAvailable(Z)Z

    const/4 v0, 0x0

    .line 916
    sput-boolean v0, Lde/telekom/epub/ui/activities/SearchActivity;->mSearchIsLeft:Z

    .line 917
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mShopSearchRunning:Z

    .line 918
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mBibSearchRunning:Z

    .line 919
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->mWebViewHasConnectionError:Z

    .line 920
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/SearchActivity;->checkShowingDebugSettingsButton()V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 0

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 0

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 2

    .line 928
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onWifiRequestSuccessful()V

    .line 929
    sget-object v0, Lde/telekom/epub/ui/activities/SearchActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onWifiRequestSuccessful"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 930
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->lastUsedSearchText:Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->startSearch(Ljava/lang/String;)V

    return-void
.end method

.method protected refreshContentList()V
    .locals 1

    .line 899
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->startSearch(Ljava/lang/String;)V

    return-void
.end method

.method protected selectAllItems()V
    .locals 0

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
