.class public Lde/telekom/epub/ui/activities/TxtViewerActivity;
.super Lde/telekom/epub/ui/activities/BasicViewerActivity;
.source "TxtViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;,
        Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;,
        Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;,
        Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private dogearImage:Landroid/widget/ImageView;

.field private extraction:Lde/telekom/epub/dom/text/TextExtraction;

.field private openedFromPDF:Z

.field private final pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

.field private pageCountText:Landroid/widget/TextView;

.field private searchStartPage:I

.field private startIndex:I

.field private txtDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private txtView:Lde/telekom/epub/ui/views/TxtView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 233
    const-class v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 51
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;-><init>()V

    const/4 v0, 0x0

    .line 237
    iput v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->startIndex:I

    .line 238
    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    .line 242
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openedFromPDF:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/TxtViewerActivity;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->updatePageCountView(I)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/dom/text/TextExtraction;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/dom/text/TextExtraction;)Lde/telekom/epub/dom/text/TextExtraction;
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/TxtViewerActivity;)I
    .locals 0

    .line 51
    iget p0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->startIndex:I

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 51
    iget-object p0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method private initTxtDeliverable()V
    .locals 2

    .line 426
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v1, :cond_1

    .line 427
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 428
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ""

    .line 429
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 430
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->startIndex:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 432
    iput v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->startIndex:I

    .line 434
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->initDogearController()V

    :cond_1
    return-void
.end method

.method private initViews(Z)V
    .locals 3

    const v0, 0x7f080678

    .line 440
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TxtView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/high16 v1, -0x1000000

    .line 441
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TxtView;->setTextColor(I)V

    .line 442
    new-instance v0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V

    .line 443
    iget-object v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TxtView;->setTxtViewListener(Lde/telekom/epub/ui/views/TxtView$TxtViewListener;)V

    if-eqz p1, :cond_0

    .line 445
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    new-instance v0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->setErrorListener(Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;)V

    .line 461
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->setTextAppearanceValues(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    .line 462
    new-instance p1, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    new-instance v2, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TxtView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const p1, 0x7f080677

    .line 561
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->pageCountText:Landroid/widget/TextView;

    const p1, 0x7f080676

    .line 562
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const v0, 0x7f080675

    .line 563
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearImage:Landroid/widget/ImageView;

    .line 565
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 567
    new-instance v2, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearImage:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void
.end method

.method private openDocumentAndDisplay()V
    .locals 3

    .line 708
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->filePath:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->filePath:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 709
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openedFromPDF:Z

    .line 711
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->filePath:Ljava/lang/String;

    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->filePath:Ljava/lang/String;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->filePath:Ljava/lang/String;

    .line 712
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openDocumentAsync(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    .line 714
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openedFromPDF:Z

    .line 716
    invoke-static {}, Lde/telekom/epub/dom/text/TextExtractionManager;->getInstance()Lde/telekom/epub/dom/text/TextExtractionManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/text/TextExtractionManager;->getExtraction()Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->extraction:Lde/telekom/epub/dom/text/TextExtraction;

    .line 717
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/dom/text/TextExtraction;->getTextBuffer()Ljava/lang/StringBuffer;

    move-result-object v0

    iget v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->startIndex:I

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/views/TxtView;->initializeTxtView(Ljava/lang/StringBuffer;I)V

    :goto_1
    return-void
.end method

.method private updatePageCountView(I)V
    .locals 5

    .line 830
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->pageCountText:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x1

    add-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v1, v3

    .line 831
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getPageCount()D

    move-result-wide v3

    double-to-int p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    const p1, 0x7f0e05cc

    .line 830
    invoke-virtual {p0, p1, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public addSelection(Landroid/util/Pair;)I
    .locals 1

    .line 257
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView;->addHighlight(Landroid/util/Pair;)I

    move-result p1

    return p1
.end method

.method public calculatePageNumber(Ljava/lang/String;)D
    .locals 2

    .line 266
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView;->getPageNumberForIndex(I)I

    move-result p1

    int-to-double v0, p1

    return-wide v0
.end method

.method protected checkForDogEarsOnPages(D)V
    .locals 2

    .line 276
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->getDogears()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 279
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerDogears;->getDogears()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanDogear;

    .line 280
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, ""

    .line 281
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 282
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 283
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TxtView;->isOnCurrentPage(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    .line 284
    invoke-virtual {p0, p2, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 287
    invoke-virtual {p0, p2, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_0

    .line 290
    :cond_1
    sget-object p2, Lde/telekom/epub/ui/activities/TxtViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Dogear has empty bookmark!"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method protected closeDocument()V
    .locals 2

    .line 314
    sget-object v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "closing txt document. releasing textextractionmanager resources..."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    sget-object v0, Lde/telekom/epub/ui/views/TxtView;->TEXT_BUFFER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 316
    :try_start_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openedFromPDF:Z

    if-eqz v1, :cond_0

    .line 317
    invoke-static {}, Lde/telekom/epub/dom/text/TextExtractionManager;->getInstance()Lde/telekom/epub/dom/text/TextExtractionManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/text/TextExtractionManager;->getExtraction()Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/text/TextExtraction;->reset()V

    .line 319
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public compare(Lde/telekom/epub/business/beans/BeanBookmark;Lde/telekom/epub/business/beans/BeanBookmark;)I
    .locals 0

    .line 328
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanBookmark;->getDocumentPosition()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 329
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanBookmark;->getDocumentPosition()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public getControllerSearch()Lde/telekom/epub/search/ControllerSearch;
    .locals 1

    .line 246
    new-instance v0, Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearch;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-object v0
.end method

.method public getCurrentPageLocation()Ljava/lang/String;
    .locals 2

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPageStartPosition()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 354
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getCurrentPageNumber()I
    .locals 1

    .line 365
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v0

    return v0
.end method

.method public getPageCount()D
    .locals 2

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v0

    int-to-double v0, v0

    return-wide v0
.end method

.method protected getReaderType()I
    .locals 1

    .line 383
    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    return v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080674

    return v0
.end method

.method public handleStatusbarIsShowing(Z)V
    .locals 0

    .line 421
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    return-void
.end method

.method protected isOnDocumentEndPosition()Z
    .locals 4

    .line 858
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 859
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 860
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    .line 861
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v3

    if-ne v0, v3, :cond_1

    :goto_0
    const/4 v1, 0x1

    goto :goto_1

    .line 864
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 865
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v0

    add-int/2addr v0, v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v3

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public navigateToLocation(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, ""

    .line 579
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 580
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 582
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TxtView;->navigateToIndex(I)V

    .line 584
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 585
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    .line 586
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 588
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->setNavigating(Z)V

    .line 589
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideProgressDialog()V

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 605
    iput-object p2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 606
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Z)V
    .locals 0

    .line 597
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    return-void
.end method

.method public navigateToPage(D)V
    .locals 2

    .line 615
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TxtView;->setPageTurned(Z)V

    .line 616
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    double-to-int p1, p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    return-void
.end method

.method public navigateToPage(DZ)V
    .locals 0

    .line 60
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->navigateToPage(D)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 301
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 302
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->setOrientationChanged(Z)V

    .line 304
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->setTextColor(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    const v0, 0x7f0b0142

    .line 625
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->setContentView(I)V

    .line 626
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreate(Landroid/os/Bundle;)V

    .line 627
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "cde.telekom.epub.EXTRA_EXTRACTED_TEXT_AVAILABLE"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 628
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->initTxtDeliverable()V

    .line 629
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->initViews(Z)V

    .line 630
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->openDocumentAndDisplay()V

    .line 631
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    return-void
.end method

.method public onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 0

    .line 647
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 648
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TxtView;->setTextAppearanceValues(Lde/telekom/epub/ui/utils/DocumentFontSettings;)V

    return-void
.end method

.method public onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 2

    .line 637
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 638
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    return-void
.end method

.method public onPageSelectedFromSeekbar(D)V
    .locals 2

    .line 657
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TxtView;->setPageTurned(Z)V

    .line 658
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    double-to-int p1, p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 336
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 337
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 342
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onResume()V

    .line 343
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method public onSearchCanceled(Z)V
    .locals 2

    .line 683
    iget v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->searchStartPage:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-eqz p1, :cond_0

    .line 685
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->setPageTurned(Z)V

    .line 686
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    iget v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->searchStartPage:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->showPage(I)Z

    .line 688
    :cond_0
    iput v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->searchStartPage:I

    :cond_1
    return-void
.end method

.method public onSearchStart(Ljava/lang/String;)Z
    .locals 0

    .line 674
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->searchStartPage:I

    const/4 p1, 0x1

    return p1
.end method

.method protected onTriggeredPageTurn(Z)V
    .locals 1

    .line 872
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isTapEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    if-eqz v0, :cond_0

    .line 873
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 874
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideForwardToInternalLinkLocationButton()V

    if-eqz p1, :cond_0

    .line 875
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isRecommendationScreenShown:Z

    if-nez p1, :cond_0

    .line 876
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TxtView;->showNextPage()Z

    :cond_0
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method

.method public openDocumentAsync(Ljava/lang/String;)V
    .locals 1

    .line 730
    new-instance v0, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 777
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$3;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected postHideMenu()V
    .locals 0

    return-void
.end method

.method protected preShowMenu()V
    .locals 0

    return-void
.end method

.method public removeHighlight(IZ)V
    .locals 1

    .line 788
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/views/TxtView;->removeHightlight(IZ)V

    return-void
.end method

.method public removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 0

    return-void
.end method

.method protected setBookmarkForDeliverable()V
    .locals 2

    .line 801
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtDeliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 802
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 804
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 806
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPage()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 807
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity;->txtView:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    :cond_1
    return-void
.end method

.method public setLastTimeSurfaceFlingerActive(J)V
    .locals 0

    return-void
.end method

.method protected updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
    .locals 0

    .line 819
    new-instance p1, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Z)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
