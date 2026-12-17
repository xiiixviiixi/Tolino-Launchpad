.class public Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FirstTimeUsageCountrySelectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$WiFiConnectionListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;
    }
.end annotation


# static fields
.field private static final NUMBER_OF_LIST_ELEMENTS:I = 0xa


# instance fields
.field private countryListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

.field private isFirstTimeUsage:Z

.field private selectedCountry:Lde/telekom/epub/business/beans/BeanCountryFtu;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->selectedCountry:Lde/telekom/epub/business/beans/BeanCountryFtu;

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/business/beans/BeanCountryFtu;)Lde/telekom/epub/business/beans/BeanCountryFtu;
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->selectedCountry:Lde/telekom/epub/business/beans/BeanCountryFtu;

    return-object p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->countryListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->proceedCountrySelectionRequest()V

    return-void
.end method

.method private initViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 80
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 81
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e029e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 83
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 84
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 85
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 87
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getCountryOptions()Ljava/util/List;

    move-result-object v0

    .line 91
    new-instance v1, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->countryListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

    const v0, 0x7f080300

    .line 92
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 93
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->countryListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageCountryListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 94
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$CountryItemClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;)V

    .line 95
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 104
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity$1;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private proceedCountrySelectionRequest()V
    .locals 3

    .line 162
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->selectedCountry:Lde/telekom/epub/business/beans/BeanCountryFtu;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 163
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->showProgressDialog(ZZ)V

    .line 164
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 165
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->isFirstTimeUsage:Z

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 166
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->selectedCountry:Lde/telekom/epub/business/beans/BeanCountryFtu;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectCountry(Lde/telekom/epub/business/beans/BeanCountryFtu;)V

    :cond_0
    return-void
.end method

.method private proceedFailedFtu()V
    .locals 2

    .line 172
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_0

    .line 173
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 175
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 177
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0802ff

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 114
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 115
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->isFirstTimeUsage:Z

    if-eqz p1, :cond_0

    .line 117
    sget-boolean p1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-eqz p1, :cond_1

    .line 118
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 119
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 120
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->startActivity(Landroid/content/Intent;)V

    .line 121
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->finish()V

    return-void

    .line 129
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00b1

    .line 131
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->setContentView(I)V

    .line 132
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->initViews()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 137
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 138
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->enableHomeButton()V

    .line 139
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 152
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 153
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->disableHomeButton()V

    const/4 v0, 0x0

    .line 154
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 182
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->proceedFailedFtu()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 187
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageCountrySelectionActivity;->proceedCountrySelectionRequest()V

    return-void
.end method
