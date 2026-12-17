.class public Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "DeviceInfoContactActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;
    }
.end annotation


# instance fields
.field private resellerLogo:Landroid/widget/ImageView;

.field private resellerName:Lde/telekom/epub/ui/views/TelekomTextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerName:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->showShopLogo(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private initBrandName()V
    .locals 3

    .line 126
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    const v1, 0x7f08024a

    .line 127
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    const v1, 0x7f08024b

    .line 128
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerName:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 129
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 132
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;)V

    invoke-static {v1, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    goto :goto_1

    .line 133
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerName:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method private initCommonViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e0503

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 99
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 100
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 101
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->initBrandName()V

    const v0, 0x7f080249

    .line 111
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 112
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringSupportContact()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08022a

    .line 114
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 115
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showShopLogo(Landroid/graphics/Bitmap;)V
    .locals 3

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 143
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 144
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 148
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 149
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->resellerLogo:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080248

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 88
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b005e

    .line 89
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->setContentView(I)V

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->initCommonViews()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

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
