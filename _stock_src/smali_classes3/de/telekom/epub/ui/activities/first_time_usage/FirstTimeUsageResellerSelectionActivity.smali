.class public Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FirstTimeUsageResellerSelectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$WiFiConnectionListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$BackButtonClickListener;
    }
.end annotation


# static fields
.field private static final NUMBER_OF_LIST_ELEMENTS:I = 0xa


# instance fields
.field private isFirstTimeUsage:Z

.field private promotedResellerId:I

.field private resellerListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

.field private selectedResellerId:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->selectedResellerId:I

    .line 81
    iput v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->promotedResellerId:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->resellerListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;I)I
    .locals 0

    .line 32
    iput p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->selectedResellerId:I

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->proceedResellerSelectionRequest()V

    return-void
.end method

.method private initResellerListArea()V
    .locals 5

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 94
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v1

    .line 95
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getResellerOptions()Ljava/util/List;

    move-result-object v1

    .line 96
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 97
    new-instance v2, Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {v2}, Lde/telekom/epub/business/beans/BeanResellerFtu;-><init>()V

    .line 98
    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setId(I)V

    const-string v4, "Prodref OAuth Simulator"

    .line 99
    invoke-virtual {v2, v4}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setName(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v2, v3}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setShowPromotion(Z)V

    .line 101
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz v1, :cond_1

    .line 103
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 104
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 v1, 0x0

    .line 105
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 106
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanResellerFtu;->isShowPromotion()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 107
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 108
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->promotedResellerId:I

    .line 113
    :cond_1
    new-instance v1, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->resellerListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    const v0, 0x7f08030f

    .line 114
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 115
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->resellerListAdapter:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 116
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$ResellerItemClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;)V

    .line 117
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 126
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 136
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 137
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e02a4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 139
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 140
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$BackButtonClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 141
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 143
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->initResellerListArea()V

    return-void
.end method

.method private proceedFailedFtu()V
    .locals 2

    .line 189
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_0

    .line 190
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 192
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 194
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private proceedResellerSelectionRequest()V
    .locals 3

    .line 198
    iget v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->selectedResellerId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 201
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->showProgressDialog(ZZ)V

    .line 202
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 203
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->isFirstTimeUsage:Z

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 204
    iget v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->selectedResellerId:I

    iget v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->promotedResellerId:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectReseller(II)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08030d

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 149
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 150
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->isFirstTimeUsage:Z

    if-eqz p1, :cond_0

    .line 152
    sget-boolean p1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-eqz p1, :cond_1

    .line 153
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 154
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 155
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->startActivity(Landroid/content/Intent;)V

    .line 156
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->finish()V

    return-void

    .line 160
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00b6

    .line 161
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->setContentView(I)V

    .line 162
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->initViews()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 170
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->clearRequestListener()V

    .line 171
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 179
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 180
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->disableHomeButton()V

    .line 181
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 182
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 212
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->proceedFailedFtu()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 217
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerSelectionActivity;->proceedResellerSelectionRequest()V

    return-void
.end method
