.class public Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "DictionarySelectionDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;,
        Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;,
        Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private activateDictionarySelectionButton:Landroid/widget/Button;

.field private cancelButton:Landroid/widget/Button;

.field private closeButton:Landroid/view/View;

.field private context:Landroid/app/Activity;

.field private currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field private dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

.field private dictionarySelectionListener:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;

.field private documentLanguage:Ljava/lang/String;

.field private isTranslationLookup:Z

.field private languageSelectionAdapter:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

.field private linkOnlineDictionaries:Z

.field private showMissingDictionaryWarning:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    const-class v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;Lde/telekom/epub/ui/menu/handler/DictionaryManager;ZLjava/lang/String;Lde/telekom/epub/business/beans/BeanDictionaryInfo;ZZ)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 323
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    .line 304
    iput-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->linkOnlineDictionaries:Z

    const/4 v0, 0x0

    .line 305
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    .line 324
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    .line 325
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionarySelectionListener:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;

    .line 326
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 327
    iput-boolean p4, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    .line 328
    iput-object p5, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    .line 329
    iput-object p6, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 330
    iput-boolean p7, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->linkOnlineDictionaries:Z

    .line 331
    iput-boolean p8, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->showMissingDictionaryWarning:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionarySelectionListener:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/view/View;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/widget/Button;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->cancelButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Landroid/widget/Button;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->activateDictionarySelectionButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->languageSelectionAdapter:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    return p0
.end method

.method private getWarningMessage(Landroid/widget/TextView;Z)Ljava/lang/String;
    .locals 3

    .line 402
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 405
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getDefaultSecondLanguageForTranslationDictionary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 407
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    invoke-static {v1, p1}, Lde/telekom/epub/business/DataFacade;->isDictionaryDownloadAvailable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 411
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0e0602

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 414
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 420
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0e0600

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 415
    :cond_4
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    .line 416
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0e0601

    .line 417
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 424
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 425
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    invoke-virtual {v1, v2, p2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getMissingDictionaryName(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v0

    .line 426
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_5
    return-object p1
.end method

.method private initDialogButtons()V
    .locals 2

    .line 489
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DialogButtonClickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;)V

    const v1, 0x7f0806be

    .line 490
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->closeButton:Landroid/view/View;

    .line 491
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806bd

    .line 492
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->cancelButton:Landroid/widget/Button;

    .line 493
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0806bc

    .line 494
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->activateDictionarySelectionButton:Landroid/widget/Button;

    .line 495
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initPagingView()V
    .locals 8

    .line 434
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineTranslationDictionaries()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 437
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    invoke-virtual {v0}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getAllOfflineWordbooks()Ljava/util/List;

    move-result-object v0

    :goto_0
    move-object v3, v0

    .line 439
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    iget-object v4, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    iget-object v5, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    iget-boolean v6, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    iget-boolean v7, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->linkOnlineDictionaries:Z

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;Ljava/util/List;Lde/telekom/epub/ui/menu/handler/DictionaryManager;Lde/telekom/epub/business/beans/BeanDictionaryInfo;ZZ)V

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->languageSelectionAdapter:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    .line 442
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getCount()I

    move-result v0

    .line 443
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f09001d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 445
    iget-boolean v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->showMissingDictionaryWarning:Z

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, -0x2

    :cond_1
    const v2, 0x7f0800e0

    .line 450
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    const v3, 0x7f0806bf

    .line 451
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-gt v0, v1, :cond_3

    const/16 v1, 0x8

    .line 453
    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    add-int/lit8 v1, v0, 0x2

    .line 456
    iget-boolean v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->showMissingDictionaryWarning:Z

    if-eqz v2, :cond_2

    add-int/lit8 v1, v1, 0x2

    .line 459
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    .line 460
    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f060319

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    mul-int v1, v1, v2

    .line 463
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 465
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 468
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->context:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f060317

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    const v2, 0x7f0800e1

    .line 472
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    move v0, v1

    :goto_1
    const v1, 0x7f0800e6

    .line 474
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/PagingView;

    .line 475
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->languageSelectionAdapter:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-virtual {v1, v2, v0}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 476
    new-instance v0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$1;-><init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;)V

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 0

    .line 376
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initWarningTextView()V

    .line 377
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initPagingView()V

    .line 378
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initDialogButtons()V

    .line 379
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initPagingView()V

    return-void
.end method

.method private initWarningTextView()V
    .locals 2

    const v0, 0x7f0806c0

    .line 384
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 385
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->showMissingDictionaryWarning:Z

    if-eqz v1, :cond_0

    .line 386
    iget-boolean v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->getWarningMessage(Landroid/widget/TextView;Z)Ljava/lang/String;

    move-result-object v1

    .line 387
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 388
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 390
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 368
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 369
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b008f

    .line 370
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->setContentView(I)V

    .line 371
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initViews()V

    return-void
.end method

.method public updateDialogProperties(Lde/telekom/epub/ui/menu/handler/DictionaryManager;ZLde/telekom/epub/business/beans/BeanDictionaryInfo;Ljava/lang/String;ZZ)V
    .locals 0

    .line 353
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->dictionaryManager:Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    .line 354
    iput-boolean p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->isTranslationLookup:Z

    .line 355
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->currentDictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 356
    iput-object p4, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->documentLanguage:Ljava/lang/String;

    .line 357
    iput-boolean p5, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->linkOnlineDictionaries:Z

    .line 358
    iput-boolean p6, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->showMissingDictionaryWarning:Z

    .line 359
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->initViews()V

    return-void
.end method
