.class public Lde/telekom/epub/search/ControllerSearch;
.super Ljava/lang/Object;
.source "ControllerSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;,
        Lde/telekom/epub/search/ControllerSearch$NullListener;,
        Lde/telekom/epub/search/ControllerSearch$Listener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected activity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lde/telekom/epub/ui/activities/BasicViewerActivity;",
            ">;"
        }
    .end annotation
.end field

.field private controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

.field private isInSearchMode:Z

.field private listener:Lde/telekom/epub/search/ControllerSearch$Listener;

.field private searchCancelButton:Landroid/view/View;

.field private searchHintToast:Lde/telekom/epub/ui/dialog/TelekomToast;

.field private searchInputClearButton:Landroid/widget/FrameLayout;

.field private searchInputField:Landroid/widget/EditText;

.field private searchMenuBottom:Landroid/widget/RelativeLayout;

.field private searchMenuTop:Landroid/widget/LinearLayout;

.field private searchStartSearchButton:Lcom/shamanland/fonticon/FontIconView;

.field private searchStrategy:Lde/telekom/epub/search/SearchStrategy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/search/ControllerSearch;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode:Z

    .line 54
    new-instance v0, Lde/telekom/epub/search/ControllerSearch$NullListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/search/ControllerSearch$NullListener;-><init>(Lde/telekom/epub/search/ControllerSearch;Lde/telekom/epub/search/ControllerSearch$1;)V

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->listener:Lde/telekom/epub/search/ControllerSearch$Listener;

    .line 58
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    .line 59
    invoke-virtual {p0, p1}, Lde/telekom/epub/search/ControllerSearch;->setListener(Lde/telekom/epub/search/ControllerSearch$Listener;)V

    const-string v0, ""

    .line 62
    invoke-direct {p0, v0}, Lde/telekom/epub/search/ControllerSearch;->newSearchStrategy(Ljava/lang/String;)Lde/telekom/epub/search/SearchStrategy;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStrategy:Lde/telekom/epub/search/SearchStrategy;

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/search/ControllerSearch;->newControllerSearchResult()Lde/telekom/epub/search/ControllerSearchResult;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    const v0, 0x7f08070d

    .line 65
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    .line 66
    new-instance v2, Lde/telekom/epub/search/ControllerSearch$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/search/ControllerSearch$1;-><init>(Lde/telekom/epub/search/ControllerSearch;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f080705

    .line 73
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuBottom:Landroid/widget/RelativeLayout;

    const v0, 0x7f0800ed

    .line 74
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    .line 75
    new-instance v2, Lde/telekom/epub/search/ControllerSearch$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/search/ControllerSearch$2;-><init>(Lde/telekom/epub/search/ControllerSearch;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    const v0, 0x7f0800ec

    .line 86
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputClearButton:Landroid/widget/FrameLayout;

    const v0, 0x7f0800eb

    .line 87
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/shamanland/fonticon/FontIconView;

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStartSearchButton:Lcom/shamanland/fonticon/FontIconView;

    const v2, 0x7f0e032f

    .line 88
    invoke-virtual {v0, v2}, Lcom/shamanland/fonticon/FontIconView;->setText(I)V

    const v0, 0x7f080706

    .line 89
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearch;->searchCancelButton:Landroid/view/View;

    .line 91
    new-instance p1, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/search/ControllerSearch$SearchMenuButtonListener;-><init>(Lde/telekom/epub/search/ControllerSearch;Lde/telekom/epub/search/ControllerSearch$1;)V

    .line 92
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputClearButton:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStartSearchButton:Lcom/shamanland/fonticon/FontIconView;

    invoke-virtual {v0, p1}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchCancelButton:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/search/ControllerSearch;->preprocessSearch()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/FrameLayout;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputClearButton:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/search/ControllerSearch;)Landroid/widget/EditText;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/search/ControllerSearch;)Lde/telekom/epub/search/ControllerSearchResult;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/search/ControllerSearch;)Lcom/shamanland/fonticon/FontIconView;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStartSearchButton:Lcom/shamanland/fonticon/FontIconView;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/search/ControllerSearch;)Landroid/view/View;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/search/ControllerSearch;->searchCancelButton:Landroid/view/View;

    return-object p0
.end method

.method private makeSearchMenuInvisible()V
    .locals 4

    .line 147
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 151
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    const-string v1, "input_method"

    .line 152
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 153
    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 154
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    .line 155
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x0

    .line 156
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    :cond_1
    return-void
.end method

.method private makeSearchMenuVisible()V
    .locals 4

    .line 164
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 170
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 171
    new-instance v1, Landroid/content/Intent;

    const-string v3, "de.telekom.epub.action.OVERLAY_ATTACHED"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v1, 0x1

    .line 172
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 174
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    const-string v1, "input_method"

    .line 175
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 176
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private newControllerSearchResult()Lde/telekom/epub/search/ControllerSearchResult;
    .locals 2

    .line 236
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 238
    instance-of v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_0

    .line 239
    new-instance v1, Lde/telekom/epub/search/rmsdk/ControllerSearchResultRmsdk;

    invoke-direct {v1, v0, p0}, Lde/telekom/epub/search/rmsdk/ControllerSearchResultRmsdk;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    return-object v1

    .line 241
    :cond_0
    instance-of v1, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    if-eqz v1, :cond_1

    .line 242
    new-instance v1, Lde/telekom/epub/search/text/ControllerSearchResultText;

    invoke-direct {v1, v0, p0}, Lde/telekom/epub/search/text/ControllerSearchResultText;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    return-object v1

    .line 244
    :cond_1
    instance-of v1, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz v1, :cond_2

    .line 245
    new-instance v1, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;

    invoke-direct {v1, v0, p0}, Lde/telekom/epub/search/readium/ControllerSearchResultReadium;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/search/ControllerSearch;)V

    return-object v1

    .line 248
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unknown BasicViewerActivity subclass."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private newSearchStrategy(Ljava/lang/String;)Lde/telekom/epub/search/SearchStrategy;
    .locals 9

    .line 213
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 215
    instance-of v1, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_0

    .line 216
    new-instance v1, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;

    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getDocument()Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v0

    invoke-direct {v1, v2, p1, v0}, Lde/telekom/epub/search/rmsdk/SearchStrategyRmsdk;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Document;)V

    return-object v1

    .line 218
    :cond_0
    instance-of v1, v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    if-eqz v1, :cond_1

    const v1, 0x7f080678

    .line 219
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TxtView;

    .line 220
    new-instance v1, Lde/telekom/epub/search/text/SearchStrategyText;

    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-direct {v1, v2, p1, v0}, Lde/telekom/epub/search/text/SearchStrategyText;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lde/telekom/epub/ui/views/TxtView;)V

    return-object v1

    .line 222
    :cond_1
    instance-of v1, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz v1, :cond_2

    .line 223
    check-cast v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    .line 224
    new-instance v8, Lde/telekom/epub/search/readium/SearchStrategyReadium;

    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    .line 225
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getReadiumJSApi()Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v4

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPackage()Lorg/readium/sdk/android/Package;

    move-result-object v5

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getFirstVisibleCfi()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentSpineIdref()Ljava/lang/String;

    move-result-object v7

    move-object v1, v8

    move-object v3, p1

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/search/readium/SearchStrategyReadium;-><init>(Lde/telekom/epub/search/ControllerSearchResult;Ljava/lang/String;Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setSearchListener(Lde/telekom/epub/search/readium/SearchListener;)V

    return-object v8

    .line 231
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown BasicViewerActivity subclass."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private preprocessSearch()V
    .locals 5

    .line 181
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->activity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/search/ControllerSearch;->resetSearchResults()V

    .line 189
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 190
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-le v2, v3, :cond_1

    .line 191
    invoke-virtual {p0}, Lde/telekom/epub/search/ControllerSearch;->getListener()Lde/telekom/epub/search/ControllerSearch$Listener;

    move-result-object v2

    invoke-interface {v2, v1}, Lde/telekom/epub/search/ControllerSearch$Listener;->onSearchStart(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 193
    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->clearFocus()V

    const-string v2, "input_method"

    .line 194
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 195
    iget-object v2, p0, Lde/telekom/epub/search/ControllerSearch;->searchInputField:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 198
    invoke-direct {p0, v1}, Lde/telekom/epub/search/ControllerSearch;->newSearchStrategy(Ljava/lang/String;)Lde/telekom/epub/search/SearchStrategy;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStrategy:Lde/telekom/epub/search/SearchStrategy;

    .line 199
    invoke-interface {v0}, Lde/telekom/epub/search/SearchStrategy;->start()V

    goto :goto_0

    .line 202
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/search/ControllerSearch;->searchHintToast:Lde/telekom/epub/ui/dialog/TelekomToast;

    if-eqz v1, :cond_2

    .line 203
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomToast;->cancel()V

    :cond_2
    const v1, 0x7f0e0620

    const/4 v2, 0x1

    const/4 v3, -0x1

    .line 205
    iget-object v4, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    .line 206
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v4

    .line 205
    invoke-static {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/dialog/TelekomToast;->makeText(Landroid/content/Context;IIII)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchHintToast:Lde/telekom/epub/ui/dialog/TelekomToast;

    .line 207
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->show()V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public final cancelSearchMode(Z)V
    .locals 1

    .line 115
    iget-boolean v0, p0, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 118
    iput-boolean v0, p0, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode:Z

    .line 120
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchHintToast:Lde/telekom/epub/ui/dialog/TelekomToast;

    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->cancel()V

    .line 124
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/search/ControllerSearch;->resetSearchResults()V

    .line 126
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->makeSearchResultMenuInvisible()V

    .line 127
    invoke-direct {p0}, Lde/telekom/epub/search/ControllerSearch;->makeSearchMenuInvisible()V

    .line 129
    invoke-virtual {p0}, Lde/telekom/epub/search/ControllerSearch;->getListener()Lde/telekom/epub/search/ControllerSearch$Listener;

    move-result-object v0

    invoke-interface {v0, p1}, Lde/telekom/epub/search/ControllerSearch$Listener;->onSearchCanceled(Z)V

    return-void
.end method

.method protected final getListener()Lde/telekom/epub/search/ControllerSearch$Listener;
    .locals 1

    .line 283
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->listener:Lde/telekom/epub/search/ControllerSearch$Listener;

    return-object v0
.end method

.method public final isInSearchMode()Z
    .locals 1

    .line 133
    iget-boolean v0, p0, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode:Z

    return v0
.end method

.method public final isMenuVisible()Z
    .locals 1

    .line 137
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuTop:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchMenuBottom:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public resetSearchResults()V
    .locals 1

    .line 252
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->searchStrategy:Lde/telekom/epub/search/SearchStrategy;

    if-eqz v0, :cond_0

    .line 254
    invoke-interface {v0}, Lde/telekom/epub/search/SearchStrategy;->close()V

    .line 256
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/search/ControllerSearch;->controllerSearchResult:Lde/telekom/epub/search/ControllerSearchResult;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearchResult;->resetSearchResults()V

    return-void
.end method

.method protected final setListener(Lde/telekom/epub/search/ControllerSearch$Listener;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearch;->listener:Lde/telekom/epub/search/ControllerSearch$Listener;

    return-void
.end method

.method public final startSearchMode()V
    .locals 1

    const/4 v0, 0x1

    .line 104
    iput-boolean v0, p0, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode:Z

    .line 105
    invoke-direct {p0}, Lde/telekom/epub/search/ControllerSearch;->makeSearchMenuVisible()V

    return-void
.end method
