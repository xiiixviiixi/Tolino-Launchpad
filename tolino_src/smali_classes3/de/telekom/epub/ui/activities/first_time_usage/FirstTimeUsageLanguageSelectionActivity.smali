.class public Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FirstTimeUsageLanguageSelectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final NUMBER_OF_LIST_ELEMENTS:I = 0x6


# instance fields
.field private epubApplicationInitializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

.field private isAppInitialized:Z

.field private isUserWaiting:Z

.field private languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 106
    const-class v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 102
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isAppInitialized:Z

    .line 103
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isUserWaiting:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isAppInitialized:Z

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isAppInitialized:Z

    return p1
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isUserWaiting:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->gotoNextScreen()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->backgroundFinished()V

    return-void
.end method

.method private backgroundFinished()V
    .locals 1

    .line 115
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isUserWaiting:Z

    if-eqz v0, :cond_0

    .line 116
    new-instance v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$1;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private gotoNextScreen()V
    .locals 3

    const/4 v0, 0x0

    .line 137
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    const-string v2, "guided.tour.activity.intent.extra.user.clicked.back"

    .line 139
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 141
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->startActivity(Landroid/content/Intent;)V

    .line 142
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->finish()V

    goto :goto_0

    .line 144
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 145
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method private initViews()V
    .locals 3

    .line 151
    new-instance v0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;-><init>(Landroid/app/Activity;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    const v0, 0x7f08039e

    .line 152
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 153
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 154
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$LanguageItemClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$1;)V

    .line 155
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 164
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$2;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f080302

    .line 171
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 172
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$WelcomeImageClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FtuLanguageHelper;->wire(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    return-void
.end method

.method private resetCanceledFtu()V
    .locals 1

    .line 261
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 263
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 265
    invoke-virtual {v0}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 267
    :goto_0
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    :cond_0
    return-void
.end method

.method private resetFlightMode()V
    .locals 2

    .line 208
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiActive(Z)V

    const/4 v0, 0x0

    .line 209
    invoke-static {v0, p0}, Lde/telekom/epub/utils/Utils;->switchFlightMode(ZLandroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public getListener()Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;
    .locals 1

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->epubApplicationInitializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    if-nez v0, :cond_0

    .line 248
    new-instance v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity$3;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->epubApplicationInitializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    .line 257
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->epubApplicationInitializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080301

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 181
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 182
    sget-object p1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "languageSelection: onConfigurationChanged"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const p1, 0x7f0b00b2

    .line 183
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->setContentView(I)V

    .line 184
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->initViews()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 192
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 195
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    if-nez p1, :cond_0

    .line 196
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 197
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->startActivity(Landroid/content/Intent;)V

    .line 198
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->finish()V

    return-void

    .line 201
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0b00b2

    .line 202
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->setContentView(I)V

    .line 203
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->resetFlightMode()V

    .line 204
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->resetCanceledFtu()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 217
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 218
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getListener()Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->removeListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    .line 219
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
    .locals 3

    .line 228
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 229
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->disableHomeButton()V

    .line 230
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 231
    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    .line 233
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "languageSelection: onresume"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->initViews()V

    .line 236
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EpubApplicationInitializer;->isInitialized()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->isAppInitialized:Z

    if-nez v0, :cond_1

    .line 238
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->getListener()Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/application/EpubApplicationInitializer;->addListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    .line 241
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addPartnerWifis()V

    const/4 v0, 0x0

    .line 242
    invoke-virtual {p0, v1, v1, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;->tryConnectWifi(ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
