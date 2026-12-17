.class public Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FirstTimeUsageResellerPromotionActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;,
        Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;
    }
.end annotation


# instance fields
.field private backButton:Landroid/view/View;

.field private isFirstTimeUsage:Z

.field private promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

.field private promotedResellerButton:Lde/telekom/epub/ui/views/TelekomButton;

.field private promotedResellerLogoImageView:Landroid/widget/ImageView;

.field private promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private showOtherResellerButton:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 134
    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 135
    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/view/View;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->backButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerButton:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->selectPromotedReseller()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 42
    iget-object p0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->showOtherResellerButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->proceedResellerSelectionRequest()V

    return-void
.end method

.method private initAdvantagesOfPromotedReseller()V
    .locals 6

    .line 149
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getResellerDescription()Ljava/util/List;

    move-result-object v0

    .line 150
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const v1, 0x7f08030c

    .line 151
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TableLayout;

    const-string v2, "layout_inflater"

    .line 152
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/LayoutInflater;

    .line 153
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const v4, 0x7f0b00b5

    const/4 v5, 0x0

    .line 154
    invoke-virtual {v2, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TableRow;

    const v5, 0x7f080309

    .line 157
    invoke-virtual {v4, v5}, Landroid/widget/TableRow;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 158
    invoke-virtual {v5, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    invoke-virtual {v1, v4}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initPromotedResellerNameOrLogo()V
    .locals 4

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    if-nez v0, :cond_0

    const v0, 0x7f08030b

    .line 167
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 169
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    if-nez v0, :cond_1

    const v0, 0x7f08030a

    .line 170
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    .line 173
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 178
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerLogoImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 182
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 183
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 184
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->isBitmapRequested()Z

    move-result v1

    if-nez v1, :cond_3

    .line 185
    new-instance v1, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/business/beans/BeanResellerFtu;)V

    invoke-static {v1, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    :cond_3
    :goto_0
    return-void
.end method

.method private initViews()V
    .locals 4

    const v0, 0x7f0800b9

    .line 192
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 193
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e02a4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08030e

    .line 197
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 198
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0800b8

    .line 200
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 201
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$1;)V

    const v1, 0x7f0800ba

    .line 204
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->backButton:Landroid/view/View;

    .line 205
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    iget-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->backButton:Landroid/view/View;

    const v2, 0x7f060108

    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 208
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v1

    .line 209
    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getResellerOptions()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 210
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 212
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->initPromotedResellerNameOrLogo()V

    .line 213
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->initAdvantagesOfPromotedReseller()V

    const v1, 0x7f080307

    .line 215
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedResellerButton:Lde/telekom/epub/ui/views/TelekomButton;

    .line 216
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080308

    .line 218
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->showOtherResellerButton:Landroid/widget/LinearLayout;

    .line 219
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private proceedFailedFtu()V
    .locals 2

    .line 282
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_0

    .line 283
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 285
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 287
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private proceedResellerSelectionRequest()V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 292
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->showProgressDialog(ZZ)V

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->promotedReseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result v0

    .line 294
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v1

    .line 295
    new-instance v2, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->isFirstTimeUsage:Z

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 296
    invoke-virtual {v1, v0, v0}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectReseller(II)V

    return-void
.end method

.method private selectPromotedReseller()V
    .locals 7

    .line 301
    new-instance v4, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity$1;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080306

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 225
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 226
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->isFirstTimeUsage:Z

    if-eqz p1, :cond_0

    .line 228
    sget-boolean p1, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-eqz p1, :cond_1

    .line 229
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 230
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 231
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->startActivity(Landroid/content/Intent;)V

    .line 232
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->finish()V

    return-void

    .line 235
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00b4

    .line 236
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->setContentView(I)V

    .line 237
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->initViews()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 243
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 244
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

    .line 259
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 260
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->disableHomeButton()V

    .line 261
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 262
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 270
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->proceedFailedFtu()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 276
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageResellerPromotionActivity;->proceedResellerSelectionRequest()V

    return-void
.end method
