.class public Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$OnDictionaryButtonClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryWebViewClient;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;,
        Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private cameFromLinkList:Z

.field private currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field private currentPageInfoTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field currentWikiPage:I

.field private final dictionaryBackButtonListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;

.field private dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

.field private dictionaryInputField:Landroid/widget/EditText;

.field private dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

.field private dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private dictionaryPagingContainer:Landroid/widget/LinearLayout;

.field private dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

.field private dictionaryResultArea:Landroid/widget/RelativeLayout;

.field private dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

.field private documentLanguage:Ljava/lang/String;

.field private firstLookup:Z

.field private indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

.field private isInDictMode:Z

.field private isLastInterruptedTranslationLookup:Z

.field private isLastLookupATranslation:Z

.field private languageSelectionButtonDirectionImageView:Landroid/view/View;

.field private languageSelectionButtonLanguageOne:Landroid/widget/TextView;

.field private languageSelectionButtonLanguageTwo:Landroid/widget/TextView;

.field private languageSelectionButtton:Landroid/widget/LinearLayout;

.field private lastDictionaryCheckUpdate:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field private lastSearchStringInterrupted:Ljava/lang/String;

.field private nextWebviewPageButton:Landroid/view/View;

.field private oldViewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

.field private final pkDeliverable:J

.field private previousWebviewPageButton:Landroid/view/View;

.field private final rootView:Landroid/view/View;

.field private screenWidth:I

.field private webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

.field private wikiWebview:Landroid/webkit/WebView;

.field private wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

.field private wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 499
    const-class v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    .line 500
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 8

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 549
    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;-><init>(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;JLde/telekom/epub/business/beans/BeanDictionaryConfiguration;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;JLde/telekom/epub/business/beans/BeanDictionaryConfiguration;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;)V
    .locals 3

    .line 566
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 503
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastLookupATranslation:Z

    const/4 v1, 0x1

    .line 504
    iput-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->firstLookup:Z

    .line 509
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    const/4 v2, 0x0

    .line 513
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    .line 515
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    .line 519
    iput v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 532
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastSearchStringInterrupted:Ljava/lang/String;

    .line 533
    iput-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastInterruptedTranslationLookup:Z

    .line 534
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->cameFromLinkList:Z

    .line 535
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastDictionaryCheckUpdate:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 536
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    .line 537
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    .line 567
    iput-object p7, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryBackButtonListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;

    .line 568
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    .line 569
    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    if-eqz p3, :cond_2

    .line 571
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    const-string p2, "und"

    .line 573
    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 575
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p2, 0x2

    if-le p1, p2, :cond_2

    .line 576
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    goto :goto_1

    .line 574
    :cond_1
    :goto_0
    iput-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    .line 579
    :cond_2
    :goto_1
    iput-wide p4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->pkDeliverable:J

    .line 580
    iput-object p6, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    .line 581
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initViews()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 76
    sget-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/webkit/WebView;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initCurrentPagingPosition()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->gotoNextWebviewPage()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->gotoPreviousWebviewPage()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showAndroidTitleBar()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 0

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initLanguageSelectionButtonText(Z)V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    return-object p0
.end method

.method static synthetic access$1902(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;
    .locals 0

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/app/Activity;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)J
    .locals 2

    .line 76
    iget-wide v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->pkDeliverable:J

    return-wide v0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDicationaryFilePath(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->applyDictionaryFile(Z)V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z
    .locals 0

    .line 76
    iput-boolean p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    return p1
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->gotoSettingsDictionaryActivity(Z)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentPageInfoTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->previousWebviewPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/view/View;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->nextWebviewPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    return-object p0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->hideSoftKeyboard()V

    return-void
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;ZZZ)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showDictionarySelectionDialog(ZZZ)V

    return-void
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->oldViewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    return-object p0
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    return-object p0
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/LinearLayout;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryBackButtonListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;

    return-object p0
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->resetPaging()V

    return-void
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;Z)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->continueDictionarySearchInvokedFromBook(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/EditText;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$4002(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 0

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastDictionaryCheckUpdate:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-object p1
.end method

.method static synthetic access$4100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/util/List;)Ljava/lang/String;
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getMultiColumnHtmlString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->switchContentViews(Z)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/views/DictionaryPagingView;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Z
    .locals 0

    .line 76
    iget-boolean p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->cameFromLinkList:Z

    return p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z
    .locals 0

    .line 76
    iput-boolean p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->cameFromLinkList:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;
    .locals 0

    .line 76
    iget-object p0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    return-object p0
.end method

.method private applyDictionaryFile(Z)V
    .locals 6

    .line 586
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 587
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDicationaryFilePath(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;

    move-result-object v0

    .line 588
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v2

    .line 589
    new-instance v3, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, v5, v2}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    .line 591
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    new-instance v2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$OnDictionarySearchedListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    invoke-virtual {v0, v2}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->setOnDicationarySearchListener(Lcom/hughes/android/dictionary/TolinoDictionaryInterface$OnDictionarySearchListener;)V

    .line 592
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    if-nez v0, :cond_1

    .line 593
    new-instance v0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-virtual {v3}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->getCurrentIndex()Lcom/hughes/android/dictionary/engine/Index;

    move-result-object v3

    new-instance v4, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiLinkClickListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;)V

    invoke-direct {v0, v2, v3, v4, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;-><init>(Landroid/content/Context;Lcom/hughes/android/dictionary/engine/Index;Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$ItemLinkClickedListener;Z)V

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    .line 597
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->firstLookup:Z

    if-nez v0, :cond_2

    .line 598
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastLookupATranslation:Z

    if-eq v0, p1, :cond_2

    .line 599
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDicationaryFilePath(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;

    move-result-object v0

    .line 600
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v2, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v1

    .line 601
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->initDictionary(Ljava/io/File;Ljava/lang/String;)V

    .line 602
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-virtual {v1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->getCurrentIndex()Lcom/hughes/android/dictionary/engine/Index;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->updateIndex(Lcom/hughes/android/dictionary/engine/Index;Z)V

    .line 605
    :cond_2
    iput-boolean p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastLookupATranslation:Z

    .line 606
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->setListAdapter(Landroid/widget/BaseAdapter;)V

    .line 607
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initLanguageSelectionButton(Z)V

    return-void
.end method

.method private continueDictionarySearchInvokedFromBook(Ljava/lang/String;Z)V
    .locals 4

    .line 686
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->areDictionariesAvailable(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 687
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showMissingDictionaryErrorDialog(Z)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 693
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 694
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 695
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    const/4 v0, 0x0

    .line 698
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    if-eqz v1, :cond_2

    .line 699
    invoke-direct {p0, v1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDictionaryInfoFromDictionaryConfiguration(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    goto :goto_0

    .line 701
    :cond_2
    new-instance v1, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    .line 702
    iget-wide v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->pkDeliverable:J

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setFkeyDeliverable(J)V

    :goto_0
    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 705
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDefaultDictionaryAndUpdateConfiguration(Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    if-nez v0, :cond_3

    .line 707
    invoke-direct {p0, p2, v1, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showDictionarySelectionDialog(ZZZ)V

    return-void

    .line 711
    :cond_3
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->clone()Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v0, :cond_7

    .line 713
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->getDicationaryFilePath(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 717
    :cond_4
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->applyDictionaryFile(Z)V

    .line 718
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showAndroidTitleBar()V

    .line 719
    iput-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    .line 720
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 721
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p2, :cond_5

    .line 723
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v0

    invoke-virtual {p2, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    goto :goto_1

    .line 725
    :cond_5
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object p2

    new-instance v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 738
    :cond_6
    :goto_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch(Ljava/lang/String;)V

    return-void

    .line 714
    :cond_7
    :goto_2
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->showMissingDictionaryErrorDialog(Z)V

    return-void
.end method

.method private findLanguageSelectionButtonViews()V
    .locals 2

    .line 1090
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c5

    .line 1091
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtton:Landroid/widget/LinearLayout;

    .line 1092
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c7

    .line 1093
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageOne:Landroid/widget/TextView;

    .line 1094
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c8

    .line 1095
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageTwo:Landroid/widget/TextView;

    .line 1096
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c6

    .line 1097
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonDirectionImageView:Landroid/view/View;

    return-void
.end method

.method private getDefaultDictionaryAndUpdateConfiguration(Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 2

    .line 646
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 647
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDefaultDictionary(Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 651
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedDictionary(Ljava/lang/String;)V

    .line 652
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isDictionaryLanguageSwapped()Z

    move-result v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setDictionaryLanguageSwapped(Z)V

    goto :goto_1

    .line 654
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedWordbook(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-object v0
.end method

.method private getDicationaryFilePath(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;
    .locals 2

    .line 803
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_DICTIONARIES:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDictionaryInfoFromDictionaryConfiguration(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;Z)Lde/telekom/epub/business/beans/BeanDictionaryInfo;
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 623
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getSelectedDictionary()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 624
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 625
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDictionaryInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 626
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 627
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isDictionaryLanguageSwapped()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 628
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->isDictInfoSwapped(Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 629
    :goto_0
    invoke-virtual {p2, p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->setSwap(Z)V

    move-object v0, p2

    goto :goto_1

    .line 635
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->getSelectedWordbook()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 636
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 637
    iget-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDictionaryInfo(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    :cond_2
    :goto_1
    return-object v0
.end method

.method private getMultiColumnHtmlString(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hughes/android/dictionary/engine/HtmlEntry;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "tolino"

    .line 813
    invoke-static {p1, v0}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->htmlBody(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 814
    iget v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->screenWidth:I

    .line 816
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<html><head><style type=\'text/css\'>body{ -webkit-width: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "px; -webkit-column-width: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "px; -webkit-column-rule: none; }</style></head><body>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</body></html>"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 821
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 822
    sget-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "html="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->stripHtmlLinks(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private gotoNextWebviewPage()V
    .locals 3

    .line 977
    iget v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    invoke-virtual {v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->getnumberOfWebViewColumns()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 978
    iget v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 979
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->scrollBy(II)V

    .line 980
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initCurrentPagingPosition()V

    :cond_0
    return-void
.end method

.method private gotoPreviousWebviewPage()V
    .locals 3

    .line 968
    iget v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 969
    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 970
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    neg-int v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->scrollBy(II)V

    .line 971
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initCurrentPagingPosition()V

    :cond_0
    return-void
.end method

.method private gotoSettingsDictionaryActivity(Z)V
    .locals 3

    .line 829
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    const-class v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_DOWNLOAD_MISSING_DICTIONARY"

    .line 830
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    xor-int/lit8 p1, p1, 0x1

    const-string v1, "de.telekom.epub.intent.EXTRA_SHOW_WORDBOOK_DICTIONARIES"

    .line 831
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 832
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    const/16 v1, 0xb

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private handleDictionaryUpdate(Ljava/lang/String;)Z
    .locals 4

    .line 1299
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastDictionaryCheckUpdate:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 1300
    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    if-eqz v0, :cond_2

    .line 1302
    new-instance v3, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$17;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;)V

    invoke-static {v3, v2, v1}, Lde/telekom/epub/business/DataFacade;->updateDictionariesCheck(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V

    :cond_2
    return v0
.end method

.method private hideSoftKeyboard()V
    .locals 3

    .line 837
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    const-string v1, "input_method"

    .line 838
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 839
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private initCurrentPagingPosition()V
    .locals 2

    .line 845
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$2;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initLanguageSelectionButton(Z)V
    .locals 2

    .line 863
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initLanguageSelectionButtonText(Z)V

    .line 864
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtton:Landroid/widget/LinearLayout;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$3;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initLanguageSelectionButtonText(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 878
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 v1, 0x1

    .line 879
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v0

    .line 878
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 880
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 v2, 0x0

    .line 881
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v1

    .line 880
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 882
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageOne:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 883
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageTwo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 884
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonDirectionImageView:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 885
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageTwo:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 887
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageOne()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 888
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageOne:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 889
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonDirectionImageView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 890
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->languageSelectionButtonLanguageTwo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initSearchHeaderViews()V
    .locals 3

    .line 986
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$8;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1011
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    if-nez v0, :cond_0

    .line 1012
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800ed

    .line 1013
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    .line 1014
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$SearchInputFieldOnClickListener;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1015
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1016
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$9;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1028
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1030
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800eb

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$10;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1039
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800ec

    .line 1040
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 1041
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$11;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 4

    .line 1057
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    const v1, 0x7f080635

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 1058
    sget-object v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initViews(): rootView="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "; viewStub="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 1060
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    .line 1063
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    const v1, 0x7f0806b3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    .line 1064
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$12;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1072
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initSearchHeaderViews()V

    .line 1073
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->findLanguageSelectionButtonViews()V

    .line 1075
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c2

    .line 1076
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/DictionaryPagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    .line 1078
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->oldViewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    .line 1079
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 1082
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c1

    .line 1083
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingContainer:Landroid/widget/LinearLayout;

    .line 1085
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initWikiWebview()V

    return-void
.end method

.method private initWikiWebview()V
    .locals 3

    .line 896
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0806c9

    .line 897
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v1, 0x7f0806ca

    .line 898
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    .line 899
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$4;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 908
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 909
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 910
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/16 v1, 0xbe

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 912
    :cond_0
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_1

    .line 913
    sget-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scaleFactor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getScale()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->screenWidth:I

    .line 917
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;I)V

    iput-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    .line 920
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryWebViewClient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryWebViewClient;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 921
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 922
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    const-string v2, "HTMLOUT"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 924
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initWikiWebviewNavigation()V

    return-void
.end method

.method private initWikiWebviewNavigation()V
    .locals 2

    .line 929
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e7

    .line 930
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800ea

    .line 932
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->previousWebviewPageButton:Landroid/view/View;

    .line 933
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$5;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 940
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e9

    .line 941
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->nextWebviewPageButton:Landroid/view/View;

    .line 942
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$6;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 949
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    const v1, 0x7f0800e8

    .line 950
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentPageInfoTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 951
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$7;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method private resetPaging()V
    .locals 2

    .line 1194
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 1196
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/webkit/WebView;->scrollTo(II)V

    .line 1197
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1198
    iput v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentWikiPage:I

    .line 1199
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->webViewInterface:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$WikiWebviewJavaScriptInterface;->resetNumberOfWebviewColumns()V

    .line 1200
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->initCurrentPagingPosition()V

    .line 1201
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingView:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->resetPaging()V

    .line 1202
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->rootView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method private showAndroidTitleBar()V
    .locals 2

    .line 1222
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1223
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private showDictionarySelectionDialog(ZZZ)V
    .locals 10

    .line 672
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    if-nez v0, :cond_0

    .line 673
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    new-instance v3, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;

    invoke-direct {v3, p0, p3}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v6, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-object v1, v0

    move v5, p1

    move v8, p2

    move v9, p3

    invoke-direct/range {v1 .. v9}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;-><init>(Landroid/app/Activity;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;Lde/telekom/epub/ui/menu/handler/DictionaryManager;ZLjava/lang/String;Lde/telekom/epub/business/beans/BeanDictionaryInfo;ZZ)V

    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    goto :goto_0

    .line 677
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v3, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    iget-object v4, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    move v2, p1

    move v5, p2

    move v6, p3

    .line 678
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->updateDialogProperties(Lde/telekom/epub/ui/menu/handler/DictionaryManager;ZLde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;ZZ)V

    .line 681
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->show()V

    return-void
.end method

.method private showMissingDictionaryErrorDialog(Z)V
    .locals 16

    move-object/from16 v0, p0

    .line 1228
    iget-object v1, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1229
    iget-object v1, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e05ff

    .line 1230
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v2, 0x7f0e05fe

    .line 1231
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v2, 0x7f0e05fd

    .line 1233
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    const v2, 0x7f0e0180

    .line 1234
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 1235
    new-instance v10, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;

    move/from16 v1, p1

    invoke-direct {v10, v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$15;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 1244
    new-instance v15, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$16;

    invoke-direct {v15, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$16;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 1252
    iget-object v3, v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/4 v14, 0x1

    move-object v11, v15

    invoke-static/range {v3 .. v15}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    .line 1256
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method private startSearch(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 1278
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    .line 1279
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->handleDictionaryUpdate(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1280
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1281
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->firstLookup:Z

    if-nez v0, :cond_0

    .line 1282
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->resetPaging()V

    .line 1284
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    invoke-virtual {v0, p1}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->searchText(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1285
    iput-boolean p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->firstLookup:Z

    .line 1286
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->switchContentViews(Z)V

    :cond_1
    return-void
.end method

.method private switchContentViews(Z)V
    .locals 3

    .line 1358
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebview:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewSwipePagingLinearLayout:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingContainer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    .line 1360
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 1361
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1362
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 1364
    :cond_0
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 1365
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->wikiWebviewNavigationBar:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1366
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryPagingContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 1

    const/4 v0, 0x0

    .line 612
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    .line 613
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    if-eqz v0, :cond_0

    .line 614
    invoke-virtual {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->cleanup()V

    :cond_0
    return-void
.end method

.method public isInDictMode()Z
    .locals 1

    .line 1102
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    return v0
.end method

.method public isLanguageSelectionDialogShown()Z
    .locals 1

    .line 1107
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionarySelectionDialog:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onDictionaryButtonClicked(Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 3

    .line 1116
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 1117
    sget-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dictionary query string"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->trimWordFromSpecialCharacters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1120
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastSearchStringInterrupted:Ljava/lang/String;

    .line 1121
    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastInterruptedTranslationLookup:Z

    .line 1123
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    if-nez p1, :cond_1

    .line 1124
    new-instance p1, Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->documentLanguage:Ljava/lang/String;

    invoke-direct {p1, v1, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 1125
    new-instance v1, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;

    invoke-direct {v1, p0, v0, p2, p3}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$13;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->initDictionaries(Lde/telekom/epub/ui/menu/handler/DictionaryManager$DictionaryManagerInitializedListener;)V

    goto :goto_0

    .line 1140
    :cond_1
    invoke-direct {p0, v0, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->continueDictionarySearchInvokedFromBook(Ljava/lang/String;Z)V

    .line 1141
    invoke-interface {p3}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;->onDictionaryRequestFinished()V

    :goto_0
    return-void
.end method

.method public openDictionary(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Lde/telekom/epub/ui/menu/handler/DictionaryManager;Z)V
    .locals 1

    const/4 v0, 0x1

    .line 1155
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    .line 1156
    iput-object p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 1157
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    const/4 p1, 0x0

    .line 1158
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInterface:Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    .line 1159
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->indexAdapter:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    .line 1160
    iput-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->firstLookup:Z

    .line 1161
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->applyDictionaryFile(Z)V

    .line 1162
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->resetPaging()V

    .line 1163
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryResultArea:Landroid/widget/RelativeLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 1164
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->activity:Landroid/app/Activity;

    new-instance p2, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$14;-><init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public persitSettings()V
    .locals 2

    .line 1179
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1180
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1181
    sget-object v0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Storing last dictionary usage configuration"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->saveDictionaryConfiguration(Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)V

    :cond_1
    return-void
.end method

.method public resetDictionaryManager()V
    .locals 1

    const/4 v0, 0x0

    .line 1189
    iput-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    return-void
.end method

.method public resumeSearch(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 2

    .line 1210
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->lastSearchStringInterrupted:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1211
    iget-boolean v1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isLastInterruptedTranslationLookup:Z

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->onDictionaryButtonClicked(Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    :cond_0
    return-void
.end method

.method public setInDictMode(Z)V
    .locals 0

    .line 1217
    iput-boolean p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->isInDictMode:Z

    return-void
.end method

.method public startSearch()V
    .locals 1

    .line 1265
    invoke-direct {p0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->hideSoftKeyboard()V

    .line 1266
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->dictionaryInputField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1267
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch(Ljava/lang/String;)V

    return-void
.end method
