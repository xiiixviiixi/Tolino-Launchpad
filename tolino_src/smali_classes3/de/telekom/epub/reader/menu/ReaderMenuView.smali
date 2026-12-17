.class public Lde/telekom/epub/reader/menu/ReaderMenuView;
.super Landroid/view/View;
.source "ReaderMenuView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;,
        Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;
    }
.end annotation


# static fields
.field private static final FONT_TAB:I = 0x1

.field private static final LAYOUT_TAB:I = 0x2

.field private static final READING_TAB:I = 0x3


# instance fields
.field private chapterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private currentFontWeights:[I

.field private currentPage:I

.field private currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

.field private customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

.field private documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

.field private fontSizeSlider:Landroid/widget/SeekBar;

.field private fontWeightSlider:Landroid/widget/SeekBar;

.field private iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

.field private isBeta:Z

.field private isFirstOpen:Z

.field private layoutInflater:Landroid/view/LayoutInflater;

.field private menuViewAdvancedSettings:Landroid/view/View;

.field private menuViewMain:Landroid/view/View;

.field private menuViewSearch:Landroid/view/View;

.field private pageCount:I

.field private pageSliderSeekBar:Landroid/widget/SeekBar;

.field private readerLayout:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lde/telekom/epub/reader/model/DocumentInfo;Ljava/util/List;Lde/telekom/epub/reader/menu/IMenuPresenter;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/widget/RelativeLayout;",
            "Lde/telekom/epub/reader/model/DocumentInfo;",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;",
            "Lde/telekom/epub/reader/menu/IMenuPresenter;",
            "Z)V"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 73
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->DEFAULT_WEIGHTS:[I

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    .line 78
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    .line 79
    iput-object p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    .line 80
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->layoutInflater:Landroid/view/LayoutInflater;

    .line 81
    iput-object p3, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 82
    iput-object p4, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    const/4 p1, 0x1

    .line 83
    iput-boolean p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isFirstOpen:Z

    .line 84
    invoke-virtual {p3}, Lde/telekom/epub/reader/model/DocumentInfo;->getPageCount()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageCount:I

    .line 85
    iput-object p5, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    .line 86
    iput-boolean p6, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isBeta:Z

    .line 87
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenu()V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/reader/menu/ReaderMenuView;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateCover(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->showPageNavigationKeyboard(Z)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/reader/menu/ReaderMenuView;)I
    .locals 0

    .line 44
    iget p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageCount:I

    return p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/reader/menu/ReaderMenuView;IZ)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->handlePageChanged(IZ)V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/menu/IMenuPresenter;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->closeReader()V

    return-void
.end method

.method static synthetic access$1800(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->showRotationDialog()V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->closeMenu()V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/reader/menu/ReaderMenuView;)Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    return-object p0
.end method

.method static synthetic access$2200(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->openBookOverviewActivity(I)V

    return-void
.end method

.method static synthetic access$2300(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->selectTab(I)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->doChapterJump(Z)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->resetToPublisherDefault()V

    return-void
.end method

.method static synthetic access$2900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->showFontDialog()V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->handleFontSizeButton(Z)V

    return-void
.end method

.method static synthetic access$3100(Lde/telekom/epub/reader/menu/ReaderMenuView;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->handleFontWeightButton(Z)V

    return-void
.end method

.method static synthetic access$3200(Lde/telekom/epub/reader/menu/ReaderMenuView;F)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->changeFontSize(F)V

    return-void
.end method

.method static synthetic access$3300(Lde/telekom/epub/reader/menu/ReaderMenuView;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->changeFontWeight(I)V

    return-void
.end method

.method static synthetic access$3400(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateHibernateText()V

    return-void
.end method

.method static synthetic access$3500(Lde/telekom/epub/reader/menu/ReaderMenuView;)I
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getTimeout()I

    move-result p0

    return p0
.end method

.method private changeFontSize(F)V
    .locals 1

    .line 1198
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    .line 1200
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateFontSizeSlider(F)V

    .line 1202
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontSize(F)V

    .line 1203
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    :cond_0
    return-void
.end method

.method private changeFontWeight(I)V
    .locals 1

    .line 1191
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateFontWeightSlider(I)V

    .line 1193
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontWeight(I)V

    .line 1194
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method private clearRadioButtons()V
    .locals 2

    .line 575
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804db

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    .line 576
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    .line 577
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    .line 578
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804ce

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    .line 579
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804d7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    return-void
.end method

.method private closeMenu()V
    .locals 3

    .line 113
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 116
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/Utils;->closeKeyboardFromActivity(Landroid/content/Context;Landroid/view/View;)V

    .line 117
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x0

    .line 119
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->showPageNavigationKeyboard(Z)V

    return-void
.end method

.method private closeReader()V
    .locals 1

    .line 94
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    invoke-interface {v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->closeReader()V

    return-void
.end method

.method private doChapterJump(Z)V
    .locals 5

    .line 781
    :try_start_0
    iget v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getCurrentChapterItem(I)Lde/telekom/epub/reader/menu/ChapterItem;

    move-result-object v0

    .line 782
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_0

    .line 787
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->hasNextChapter()Z

    move-result p1

    if-eqz p1, :cond_2

    add-int/2addr v1, v3

    .line 789
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/menu/ChapterItem;

    .line 790
    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    .line 795
    :cond_0
    iget p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result v4

    if-ne p1, v4, :cond_1

    .line 796
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->hasPreviousChapter()Z

    move-result p1

    if-eqz p1, :cond_2

    sub-int/2addr v1, v3

    .line 798
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/menu/ChapterItem;

    .line 799
    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    .line 804
    :cond_1
    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    .line 808
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1, v3}, Lde/telekom/epub/reader/menu/ReaderMenuView;->handlePageChanged(IZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 811
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method private fontWeightToSliderProgress(I)I
    .locals 7

    .line 1168
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v1, :cond_1

    aget v6, v0, v3

    if-ne v6, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    goto :goto_2

    .line 1176
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length p1, p1

    sub-int/2addr p1, v5

    div-int/lit8 v4, p1, 0x2

    :goto_2
    return v4
.end method

.method private getChapterRemainingPagesText(Lde/telekom/epub/reader/menu/ChapterItem;I)Ljava/lang/String;
    .locals 3

    .line 709
    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/ChapterItem;->getEndPage()I

    move-result p1

    sub-int/2addr p1, p2

    if-eqz p1, :cond_1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_0

    .line 719
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0406

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v2

    invoke-virtual {v0, v1, p2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 716
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0e0405

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 713
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0e0404

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getCurrentChapterItem(I)Lde/telekom/epub/reader/menu/ChapterItem;
    .locals 4

    .line 729
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 730
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/menu/ChapterItem;

    if-eqz v1, :cond_0

    .line 732
    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result v2

    .line 733
    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/ChapterItem;->getEndPage()I

    move-result v3

    if-lt p1, v2, :cond_0

    if-gt p1, v3, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getTimeout()I
    .locals 3

    .line 1222
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_off_timeout"

    const v2, 0x493e0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private handleFontSizeButton(Z)V
    .locals 1

    .line 1160
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getNextNextSizeOptionAsFloat(ZF)F

    move-result p1

    .line 1161
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->changeFontSize(F)V

    return-void
.end method

.method private handleFontWeightButton(Z)V
    .locals 4

    .line 1140
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v0

    .line 1141
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightToSliderProgress(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    add-int/2addr v0, v2

    .line 1144
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length v3, p1

    sub-int/2addr v3, v2

    if-le v0, v3, :cond_1

    .line 1145
    array-length p1, p1

    add-int/lit8 v0, p1, -0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_1

    const/4 v0, 0x0

    .line 1153
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getOptionWeightAtIndex(I)I

    move-result p1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    .line 1154
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v2

    const-string v0, "fontWeightButton: sliderIndex=%d, fontWeight=%d"

    invoke-static {v0, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1155
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->changeFontWeight(I)V

    return-void
.end method

.method private handlePageChanged(IZ)V
    .locals 0

    .line 749
    iput p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    if-eqz p2, :cond_0

    .line 751
    iget-object p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageSliderSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 753
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedPageInfo()V

    .line 754
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedChapterInfo()V

    .line 755
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    iget p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-interface {p1, p2}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onJumpToPage(I)V

    return-void
.end method

.method private hasNextChapter()Z
    .locals 4

    .line 759
    iget v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getCurrentChapterItem(I)Lde/telekom/epub/reader/menu/ChapterItem;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 763
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ge v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private hasPreviousChapter()Z
    .locals 3

    .line 768
    iget v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getCurrentChapterItem(I)Lde/telekom/epub/reader/menu/ChapterItem;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 772
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private initBookmarkButton(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    const v0, 0x7f0804fb

    .line 205
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iget-boolean p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isBeta:Z

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    iget-object p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object p2

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :cond_1
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private initMenu()V
    .locals 2

    .line 173
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuMain()V

    .line 174
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initNavigationKeyboard()V

    .line 175
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuSearch()V

    .line 176
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuAdvancedSettings()V

    .line 178
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuAdvancedSettingFont()V

    .line 179
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuAdvancedSettingLayout()V

    .line 180
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuAdvancedSettingReading()V

    .line 182
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 183
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 184
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private initMenuAdvancedSettingFont()V
    .locals 4

    .line 267
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsFontTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 269
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804d0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804d1

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f080502

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 272
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f08050a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804cf

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 274
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804cd

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804cc

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804f2

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f080503

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804f5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontSizeSlider:Landroid/widget/SeekBar;

    .line 280
    sget v2, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->MAX_FONT_ARRAY_INDEX:I

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 281
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontSizeSlider:Landroid/widget/SeekBar;

    new-instance v2, Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$FontSizeSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 283
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804f6

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    .line 284
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 285
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    new-instance v2, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$FontWeightSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 286
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initMenuAdvancedSettingLayout()V
    .locals 3

    .line 291
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsLayoutTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 292
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e3

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 293
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804dc

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d9

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804da

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d6

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d5

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804df

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804de

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initMenuAdvancedSettingReading()V
    .locals 3

    .line 308
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804c7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 309
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 310
    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/ReaderMenuView$1;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 317
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 318
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804c6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 319
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804c5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    .line 320
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 321
    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/ReaderMenuView$2;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 328
    :cond_0
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 329
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f080439

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 330
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f08043a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initMenuAdvancedSettings()V
    .locals 5

    .line 252
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuAdvancedSettingsTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 253
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->layoutInflater:Landroid/view/LayoutInflater;

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    const v3, 0x7f0b00fe

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f080505

    .line 254
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804c8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 257
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e7

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804dd

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804f0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804ca

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e8

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804c9

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initMenuHead(Landroid/view/View;)V
    .locals 5

    .line 188
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuHeadTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    const v1, 0x7f0804fe

    .line 189
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 191
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initBookmarkButton(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 192
    iget-boolean v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isBeta:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-direct {p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->setBetaIconVisibility(I)V

    const v1, 0x7f0804ff

    .line 193
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x8

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const v1, 0x7f0804fc

    .line 195
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080500

    .line 196
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0804fd

    .line 197
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 199
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    if-eqz v0, :cond_3

    .line 200
    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    const/16 v3, 0x8

    .line 198
    :goto_3
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private initMenuMain()V
    .locals 6

    .line 214
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuMainTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 215
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->layoutInflater:Landroid/view/LayoutInflater;

    iget-object v3, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    const v4, 0x7f0b0105

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    .line 216
    new-instance v2, Lde/telekom/epub/reader/menu/CustomStatusBar;

    iget-object v3, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lde/telekom/epub/reader/menu/CustomStatusBar;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

    .line 217
    iget-object v3, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {v2, v3}, Lde/telekom/epub/reader/menu/CustomStatusBar;->init(Landroid/view/View;)V

    .line 218
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-direct {p0, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->initMenuHead(Landroid/view/View;)V

    .line 219
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f080504

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f080508

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804f7

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804e9

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804f3

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v4, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f060108

    invoke-static {v2, v3, v4}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 225
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804f1

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f080506

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804ec

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804ed

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v2, 0x7f080509

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageSliderSeekBar:Landroid/widget/SeekBar;

    .line 230
    iget v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageCount:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 231
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageSliderSeekBar:Landroid/widget/SeekBar;

    new-instance v2, Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$PageSliderChangeListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 232
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initMenuSearch()V
    .locals 5

    .line 236
    new-instance v0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    .line 237
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->layoutInflater:Landroid/view/LayoutInflater;

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    const v3, 0x7f0b0109

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    const v2, 0x7f08050c

    .line 238
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    const v2, 0x7f08050b

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    const v2, 0x7f08050d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->readerLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initNavigationKeyboard()V
    .locals 3

    .line 245
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f0806fe

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/KeyboardView;

    .line 246
    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/reader/menu/ReaderMenuView$NavigationKeyBoardListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/KeyboardView;->setKeyBoardEventListener(Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;)V

    const/4 v0, 0x0

    .line 247
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->showPageNavigationKeyboard(Z)V

    return-void
.end method

.method private openBookOverviewActivity(I)V
    .locals 3

    .line 374
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const-class v2, Lde/telekom/epub/reader/book_overview/BookOverviewActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 375
    iget v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    const-string v2, "current page"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "select tab"

    .line 376
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 377
    iget-boolean p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isBeta:Z

    xor-int/lit8 p1, p1, 0x1

    const-string v1, "hide_page_nums"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 378
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    const-string v1, "documentInfo"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 379
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    check-cast p1, Ljava/util/ArrayList;

    const-string v1, "chapter list"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 380
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const/16 v1, 0xa

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private openMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 0

    .line 126
    iput p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    .line 127
    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 128
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private resetToPublisherDefault()V
    .locals 2

    .line 690
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Reset to publisher default settings"

    .line 691
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 693
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 695
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    invoke-interface {v1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 697
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedFontInfo()V

    .line 698
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtons()V

    goto :goto_0

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Publisher\'s default settings already chosen!"

    .line 700
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private selectTab(I)V
    .locals 10

    .line 339
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804cb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 340
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v3, 0x7f0804d4

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 341
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v4, 0x7f0804e6

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 343
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v5, 0x7f0804d2

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/view/View;->setSelected(Z)V

    .line 344
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v7, 0x7f0804e7

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setSelected(Z)V

    .line 345
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v8, 0x7f0804dd

    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setSelected(Z)V

    const v0, 0x7f0804d3

    const/4 v9, 0x1

    if-eq p1, v9, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 359
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/View;->setSelected(Z)V

    .line 360
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 361
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 354
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/View;->setSelected(Z)V

    .line 355
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 356
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 349
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/View;->setSelected(Z)V

    .line 350
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 351
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setBetaIconVisibility(I)V
    .locals 2

    .line 210
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f08011f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private showFontDialog()V
    .locals 4

    .line 1128
    new-instance v0, Lde/telekom/epub/reader/menu/-$$Lambda$ReaderMenuView$mUvx1AZxIx46-rUmf6aKAo4AAPo;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/menu/-$$Lambda$ReaderMenuView$mUvx1AZxIx46-rUmf6aKAo4AAPo;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    .line 1135
    new-instance v1, Lde/telekom/epub/reader/menu/FontDialog;

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    iget-object v3, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Lde/telekom/epub/reader/menu/FontDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;)V

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontDialog;->show()V

    return-void
.end method

.method private showPageNavigationKeyboard(Z)V
    .locals 4

    const/4 v0, 0x0

    const v1, 0x7f0804ea

    const/16 v2, 0x8

    const v3, 0x7f080507

    if-eqz p1, :cond_0

    .line 482
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 483
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 485
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 486
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private showRotationDialog()V
    .locals 3

    .line 816
    new-instance v0, Lde/telekom/epub/reader/menu/LitesRotationDialog;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    new-instance v2, Lde/telekom/epub/reader/menu/ReaderMenuView$4;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/menu/ReaderMenuView$4;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/menu/LitesRotationDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;)V

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 822
    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->show(I)V

    return-void
.end method

.method private updateCover(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "# In-Book-Menu cover update"

    .line 440
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 441
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getDocumentPublishingType()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {p1, v0, v1, v2}, Lde/telekom/epub/utils/Utils;->createInBookMenuCover(Ljava/lang/String;ILandroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 443
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f0804f1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-object p1
.end method

.method private updateDisplayedChapterInfo()V
    .locals 4

    .line 541
    iget v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getCurrentChapterItem(I)Lde/telekom/epub/reader/menu/ChapterItem;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_1

    .line 543
    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ChapterItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 544
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    .line 545
    iget v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getChapterRemainingPagesText(Lde/telekom/epub/reader/menu/ChapterItem;I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    move-object v0, v1

    move-object v1, v2

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 548
    :goto_0
    iget v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 549
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getBookTitle()Ljava/lang/String;

    move-result-object v1

    .line 550
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getAuthorName()Ljava/lang/String;

    move-result-object v0

    .line 552
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v3, 0x7f0804eb

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 553
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v2, 0x7f0804ee

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 555
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f0804ec

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->hasNextChapter()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    const/4 v1, 0x4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 557
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f0804ed

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->hasPreviousChapter()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x4

    :goto_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateDisplayedFontInfo()V
    .locals 3

    .line 495
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateFontSizeSlider(F)V

    .line 497
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/menu/FontSettings;->getFontByName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 498
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 499
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x8

    .line 500
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 501
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateWeights(Ljava/lang/String;)V

    .line 503
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v1

    invoke-direct {p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightToSliderProgress(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private updateDisplayedPageInfo()V
    .locals 5

    .line 452
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f080508

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 453
    iget v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    iget v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "%d/%d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateFontSizeSlider(F)V
    .locals 1

    .line 1181
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontSizeSlider:Landroid/widget/SeekBar;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getIndexFromSize(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private updateFontWeightSlider(I)V
    .locals 1

    .line 1185
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightToSliderProgress(I)I

    move-result p1

    .line 1186
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private updateHibernateText()V
    .locals 2

    .line 1242
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f08043a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getTimeout()I

    move-result v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getTimeoutText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateInBookMenuCoverAsync()V
    .locals 5

    .line 417
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getCoverUrl()Ljava/lang/String;

    move-result-object v0

    .line 419
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateCover(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_0

    .line 420
    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$3;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/reader/menu/ReaderMenuView$3;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Ljava/lang/String;)V

    .line 435
    new-instance v2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3, v1, v4}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method private updateMenuUI()V
    .locals 2

    .line 391
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->customStatusBar:Lde/telekom/epub/reader/menu/CustomStatusBar;

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->update()V

    .line 392
    iget-boolean v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isFirstOpen:Z

    if-eqz v0, :cond_0

    .line 394
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const v1, 0x7f0804fa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 395
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getBookTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 396
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateInBookMenuCoverAsync()V

    const/4 v0, 0x0

    .line 397
    iput-boolean v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->isFirstOpen:Z

    .line 400
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedPageInfo()V

    .line 402
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageSliderSeekBar:Landroid/widget/SeekBar;

    iget v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentPage:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 404
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedFontInfo()V

    .line 406
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedChapterInfo()V

    .line 408
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtons()V

    .line 410
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateHibernateText()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 412
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private updateRadioButtons()V
    .locals 0

    .line 564
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtonsPageMargin()V

    .line 565
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtonsTextAlign()V

    .line 566
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtonsWordSpacing()V

    .line 567
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtonsLineHeight()V

    .line 568
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateRadioButtonsLetterSpacing()V

    return-void
.end method

.method private updateRadioButtonsLetterSpacing()V
    .locals 3

    .line 669
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LetterSpaceOptions:[I

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$LetterSpaceOptions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 684
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804ce

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_0

    .line 680
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804cc

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 676
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804cf

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 672
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804cd

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private updateRadioButtonsLineHeight()V
    .locals 3

    .line 627
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$LineHeightOptions:[I

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$LineHeightOptions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 642
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_0

    .line 638
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d6

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 634
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 630
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private updateRadioButtonsPageMargin()V
    .locals 3

    .line 583
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$PageMarginOptions:[I

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$PageMarginOptions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 598
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804db

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_0

    .line 594
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804d9

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 590
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804dc

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 586
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804da

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private updateRadioButtonsTextAlign()V
    .locals 3

    .line 605
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$TextAlignOptions:[I

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->getOptionFromString(Ljava/lang/String;)Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    .line 621
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_0

    .line 617
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804de

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 613
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 609
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804df

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private updateRadioButtonsWordSpacing()V
    .locals 3

    .line 648
    sget-object v0, Lde/telekom/epub/reader/menu/ReaderMenuView$5;->$SwitchMap$de$telekom$epub$reader$menu$FontSettings$WordSpacingOptions:[I

    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result v1

    invoke-static {v1}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->getOptionFromInt(I)Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/FontSettings$WordSpacingOptions;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 663
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v1, 0x7f0804e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    invoke-virtual {v0}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_0

    .line 659
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 655
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 651
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    const v2, 0x7f0804e2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private updateWeights(Ljava/lang/String;)V
    .locals 4

    const-string v0, "Ubuntu"

    .line 508
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 509
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->UBUNTU_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    goto :goto_0

    :cond_0
    const-string v0, "Noto Sans"

    .line 511
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 512
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->NOTOSANS_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    goto :goto_0

    :cond_1
    const-string v0, "Texturina"

    .line 514
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 515
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->TEXTURINA_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    goto :goto_0

    :cond_2
    const-string v0, "Bitter Pro"

    .line 517
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 518
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->BITTER_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    goto :goto_0

    :cond_3
    const-string v0, "Vollkorn"

    .line 521
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 522
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result p1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_4

    .line 523
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->VOLLKORN_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    goto :goto_0

    .line 526
    :cond_4
    sget-object p1, Lde/telekom/epub/ui/types/FontType;->DEFAULT_WEIGHTS:[I

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    .line 529
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length p1, p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    .line 530
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    .line 531
    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->fontWeightSlider:Landroid/widget/SeekBar;

    invoke-virtual {v2, p1}, Landroid/widget/SeekBar;->setMax(I)V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 532
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v0

    const-string p1, "fontWeightSlider, currProgress=%d, newMax=%d"

    invoke-static {p1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getOptionWeightAtIndex(I)I
    .locals 2

    if-ltz p1, :cond_0

    .line 1098
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentFontWeights:[I

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 1099
    aget p1, v0, p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getTimeoutText(I)Ljava/lang/String;
    .locals 1

    const v0, 0x493e0

    if-ne p1, v0, :cond_0

    .line 1228
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const v0, 0x7f0e0542

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const v0, 0xdbba0

    if-ne p1, v0, :cond_1

    .line 1230
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const v0, 0x7f0e0543

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const v0, 0x1b7740

    if-ne p1, v0, :cond_2

    .line 1232
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const v0, 0x7f0e0544

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const v0, 0x36ee80

    if-ne p1, v0, :cond_3

    .line 1234
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const v0, 0x7f0e0545

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1235
    :cond_3
    sget v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    if-ne p1, v0, :cond_4

    .line 1236
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->context:Landroid/content/Context;

    const v0, 0x7f0e0546

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_4
    const-string p1, ""

    :goto_0
    return-object p1
.end method

.method public isMenuShown()Z
    .locals 2

    .line 101
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewMain:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 102
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewSearch:Landroid/view/View;

    .line 103
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->menuViewAdvancedSettings:Landroid/view/View;

    .line 104
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public synthetic lambda$showFontDialog$0$ReaderMenuView(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 1129
    iget-object v1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string v1, "Font type changed: old font: %s ---> new font: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1130
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setFontType(Ljava/lang/String;)V

    .line 1131
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateDisplayedFontInfo()V

    .line 1133
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onViewingConfigChanged(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 1

    .line 150
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->isMenuShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->closeMenu()V

    goto :goto_0

    .line 153
    :cond_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->openMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V

    :goto_0
    return-void
.end method

.method public updateMenuUI(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;I)V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->chapterList:Ljava/util/List;

    .line 164
    iput p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageCount:I

    .line 165
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->pageSliderSeekBar:Landroid/widget/SeekBar;

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 166
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateMenuUI()V

    return-void
.end method

.method public updateViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 137
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    goto :goto_0

    .line 140
    :cond_0
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 142
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->updateMenuUI()V

    return-void
.end method
