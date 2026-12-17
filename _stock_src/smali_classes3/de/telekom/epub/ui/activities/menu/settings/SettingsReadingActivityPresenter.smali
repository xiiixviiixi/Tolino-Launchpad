.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;
.super Ljava/lang/Object;
.source "SettingsReadingActivityPresenter.java"


# instance fields
.field private adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

.field private context:Landroid/content/Context;

.field private pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;",
            ">;"
        }
    .end annotation
.end field

.field private view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

.field private vpHeight:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;Landroid/content/Context;I)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    .line 47
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    .line 48
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    .line 49
    iput p3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->vpHeight:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/application/ApplicationPreferencesManager;
    .locals 0

    .line 35
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;Z)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->handleLeftHandModeButtonChange(Z)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;I)Ljava/lang/Integer;
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getScreenRefreshRateButtonText(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Landroid/content/Context;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    return-object p0
.end method

.method private addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V
    .locals 4

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    iget v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->vpHeight:I

    invoke-direct {v0, v2, v3, v1}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;-><init>(Landroid/content/Context;IZ)V

    .line 89
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 91
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;

    .line 94
    :goto_0
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 95
    new-instance v0, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    iget v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->vpHeight:I

    invoke-direct {v0, v2, v3, v1}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;-><init>(Landroid/content/Context;IZ)V

    .line 96
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 97
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Requested view wont fit on a page !"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 99
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private getBetaView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
    .locals 10

    .line 105
    new-instance v9, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V

    .line 110
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenLcpWithLites()Z

    move-result v5

    new-instance v6, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$2;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V

    .line 115
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenNonLcpWithLites()Z

    move-result v8

    const v2, 0x7f0e0439

    const v4, 0x7f0e0438

    const v7, 0x7f0e0435

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lde/telekom/epub/ui/pageable/settings/DoubleCheckBoxView;-><init>(Landroid/content/Context;ILandroid/widget/CompoundButton$OnCheckedChangeListener;IZLandroid/widget/CompoundButton$OnCheckedChangeListener;IZ)V

    return-object v9
.end method

.method private getHomeButtonArea()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
    .locals 11

    .line 165
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeButtonSettingReader()I

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    const/4 v1, 0x0

    const/4 v10, 0x0

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    const/4 v1, 0x1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x2

    .line 175
    :goto_0
    new-instance v0, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    const v4, 0x7f0e04ae

    const v5, 0x7f0e04aa

    new-instance v6, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$6;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V

    const v7, 0x7f0e04ab

    const v8, 0x7f0e04ad

    const v9, 0x7f0e04ac

    move-object v2, v0

    invoke-direct/range {v2 .. v10}, Lde/telekom/epub/ui/pageable/settings/TrippleRadioButtonView;-><init>(Landroid/content/Context;IILandroid/widget/RadioGroup$OnCheckedChangeListener;IIII)V

    return-object v0
.end method

.method private getLeftHandModeView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
    .locals 7

    .line 129
    new-instance v6, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$4;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V

    .line 134
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v5

    const v2, 0x7f0e054e

    const v3, 0x7f0e054d

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;-><init>(Landroid/content/Context;IILandroid/widget/CompoundButton$OnCheckedChangeListener;Z)V

    return-object v6
.end method

.method private getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;
    .locals 1

    .line 217
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    return-object v0
.end method

.method private getScreenRefreshRateButtonText(I)Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_6

    const/16 v0, 0xa

    if-eq p1, v0, :cond_5

    const/16 v0, 0x14

    if-eq p1, v0, :cond_4

    const/16 v0, 0x28

    if-eq p1, v0, :cond_3

    const/16 v0, 0x3c

    if-eq p1, v0, :cond_2

    const/16 v0, 0x50

    if-eq p1, v0, :cond_1

    const/16 v0, 0x64

    if-eq p1, v0, :cond_0

    const p1, 0x7f0e0540

    .line 212
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_0
    const p1, 0x7f0e053e

    .line 210
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_1
    const p1, 0x7f0e053c

    .line 208
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_2
    const p1, 0x7f0e053a

    .line 206
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_3
    const p1, 0x7f0e0538

    .line 204
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_4
    const p1, 0x7f0e0536

    .line 202
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_5
    const p1, 0x7f0e0534

    .line 200
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_6
    const p1, 0x7f0e0532

    .line 198
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method private getScreenRefreshRateButtonTextId()I
    .locals 1

    .line 191
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v0

    .line 192
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getScreenRefreshRateButtonText(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method private getScreenRefreshView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
    .locals 5

    .line 138
    new-instance v0, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getScreenRefreshRateButtonTextId()I

    move-result v2

    const v3, 0x7f0e04bb

    const v4, 0x7f0e04ba

    invoke-direct {v0, v1, v3, v4, v2}, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;-><init>(Landroid/content/Context;III)V

    .line 139
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$5;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/pageable/settings/DropDownBoxView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private getTapToFlipView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;
    .locals 7

    .line 120
    new-instance v6, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    new-instance v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$3;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)V

    .line 125
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsTap2FlipEnabled()Z

    move-result v5

    const v2, 0x7f0e04d0

    const v3, 0x7f0e04cf

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/pageable/settings/SingleCheckboxView;-><init>(Landroid/content/Context;IILandroid/widget/CompoundButton$OnCheckedChangeListener;Z)V

    return-object v6
.end method

.method private handleLeftHandModeButtonChange(Z)V
    .locals 1

    .line 157
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getPreferenceManager()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLeftHandMode(Z)V

    return-void
.end method

.method private initAdapter()V
    .locals 2

    .line 81
    new-instance v0, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    invoke-direct {v0}, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    invoke-interface {v1, v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->setAdapter(Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;)V

    return-void
.end method


# virtual methods
.method handleButtonCloseClick()V
    .locals 1

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->finishScreen()V

    return-void
.end method

.method handleReadingSettingsInit()V
    .locals 4

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->context:Landroid/content/Context;

    const v2, 0x7f0e0524

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->initMenuTitle(Ljava/lang/String;)V

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->initAdapter()V

    .line 55
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getBetaView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V

    .line 56
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getLeftHandModeView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V

    .line 57
    invoke-static {}, Lde/telekom/epub/utils/UtilsDeviceInfo;->deviceHasTap2Flip()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 58
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getTapToFlipView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V

    .line 60
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/UtilsDeviceInfo;->deviceHasPhysicalHomeButton()Z

    move-result v0

    if-nez v0, :cond_1

    .line 61
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getHomeButtonArea()Lde/telekom/epub/ui/pageable/EpdViewPagerView;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V

    .line 64
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->getScreenRefreshView()Lde/telekom/epub/ui/pageable/EpdViewPagerView;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->addView(Lde/telekom/epub/ui/pageable/EpdViewPagerView;)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;

    .line 68
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    invoke-virtual {v1}, Lde/telekom/epub/ui/pageable/EpdViewPagerPageView;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 70
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;->notifyDataSetChanged()V

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-le v1, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    invoke-virtual {v1}, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;->getCount()I

    move-result v1

    invoke-interface {v0, v2, v3, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->updatePagingBar(ZZIZ)V

    return-void
.end method

.method onVpPageSelected(I)V
    .locals 3

    .line 76
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "current viewpager page is now: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->view:Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->adapter:Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;->getCount()I

    move-result v0

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;->updatePagingBarText(I)V

    return-void
.end method
