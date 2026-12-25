.class public Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AccountMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;
    }
.end annotation


# instance fields
.field private adobeAccountButton:Landroid/widget/LinearLayout;

.field private clearBrowserCacheButton:Landroid/widget/LinearLayout;

.field private closeButton:Landroid/view/View;

.field private handshakeButton:Landroid/widget/LinearLayout;

.field private horizontalLine:Landroid/view/View;

.field private lcpCareAccountButton:Landroid/widget/LinearLayout;

.field private loginLogoutButton:Landroid/widget/Button;

.field private loginTextView:Landroid/widget/TextView;

.field private settingsButtonOnClickListener:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/view/View;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->adobeAccountButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z
    .locals 0

    .line 41
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/Button;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V
    .locals 0

    .line 41
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->startHomeScreen()V

    return-void
.end method

.method private hideResellerDeviceViews()V
    .locals 2

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 263
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->horizontalLine:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 265
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private initCommonViews()V
    .locals 2

    .line 77
    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->settingsButtonOnClickListener:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    .line 78
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initHeaderTitleView(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V

    const v0, 0x7f080056

    .line 80
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginTextView:Landroid/widget/TextView;

    const v0, 0x7f080055

    .line 81
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->settingsButtonOnClickListener:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080051

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    .line 85
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->settingsButtonOnClickListener:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080047

    .line 87
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->adobeAccountButton:Landroid/widget/LinearLayout;

    .line 88
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->settingsButtonOnClickListener:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080052

    .line 90
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->lcpCareAccountButton:Landroid/widget/LinearLayout;

    .line 91
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isLcpActive()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->lcpCareAccountButton:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    const v0, 0x7f08004b

    .line 186
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->clearBrowserCacheButton:Landroid/widget/LinearLayout;

    .line 187
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f08004e

    .line 234
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 235
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    const v0, 0x7f080030

    .line 243
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->horizontalLine:Landroid/view/View;

    return-void
.end method

.method private initHeaderTitleView(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    .locals 2

    const v0, 0x7f0800b9

    .line 293
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0391

    .line 294
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 296
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->closeButton:Landroid/view/View;

    .line 297
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->closeButton:Landroid/view/View;

    const v0, 0x7f060108

    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private initResellerDeviceViews()V
    .locals 5

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->horizontalLine:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 272
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    const v0, 0x7f0e044a

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    .line 274
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 273
    invoke-virtual {p0, v0, v3}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 275
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    const v3, 0x7f0e02d8

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(I)V

    .line 279
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlHandshake()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 281
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 283
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 286
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginTextView:Landroid/widget/TextView;

    const v1, 0x7f0e044b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 287
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->loginLogoutButton:Landroid/widget/Button;

    const v1, 0x7f0e02d7

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 288
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->handshakeButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initViewVisibility()V
    .locals 1

    .line 247
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 248
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAResellerBrandedDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initResellerDeviceViews()V

    goto :goto_0

    .line 251
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->hideResellerDeviceViews()V

    goto :goto_0

    .line 254
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->hideResellerDeviceViews()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080046

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 61
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0020

    .line 63
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->setContentView(I)V

    .line 64
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initCommonViews()V

    .line 65
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initViewVisibility()V

    # "Setup now" / "Log in now" button, moved here from the menu page header.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->initAccountLoginButton(Landroid/app/Activity;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 315
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 316
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 308
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 310
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initViewVisibility()V

    # "Setup now" / "Log in now" button, moved here from the menu page header.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->initAccountLoginButton(Landroid/app/Activity;)V

    # Hardcover row and settings button on My accounts.
    invoke-static {p0}, Lde/telekom/epub/ui/hardcover/HardcoverAccount;->wire(Landroid/app/Activity;)V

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
