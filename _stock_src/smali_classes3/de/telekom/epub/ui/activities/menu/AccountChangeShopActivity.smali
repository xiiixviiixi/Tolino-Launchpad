.class public Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AccountChangeShopActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->showDeviceResetDialog()V

    return-void
.end method

.method private initCommonViews()V
    .locals 5

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->initHeaderTitleView()V

    .line 32
    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;)V

    const v1, 0x7f0800ba

    .line 39
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 40
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f060108

    .line 41
    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v1, 0x7f080040

    .line 43
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 44
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0e009e

    .line 45
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${CLOUD_NAME}"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 46
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f08003e

    .line 48
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 49
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08003f

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    .line 52
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initHeaderTitleView()V
    .locals 2

    const v0, 0x7f0800b9

    .line 63
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e046a

    .line 64
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showDeviceResetDialog()V
    .locals 1

    .line 99
    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 103
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 104
    invoke-static {p0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDeviceResetDialog(Lde/telekom/epub/ui/activities/BaseActivity;)Landroid/app/Dialog;

    move-result-object v0

    .line 105
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08003d

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 71
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b001d

    .line 72
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->setContentView(I)V

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountChangeShopActivity;->initCommonViews()V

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
