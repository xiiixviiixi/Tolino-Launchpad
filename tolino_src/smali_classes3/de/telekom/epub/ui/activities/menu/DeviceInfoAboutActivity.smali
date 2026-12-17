.class public Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "DeviceInfoAboutActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;
    }
.end annotation


# instance fields
.field private comeBackFromReader:Z

.field private gotoLicenseDocumentButton:Landroid/widget/LinearLayout;

.field private settingsMenuCloseButton:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->comeBackFromReader:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)Landroid/view/View;
    .locals 0

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->settingsMenuCloseButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->gotoLicenseDocumentButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->comeBackFromReader:Z

    return p1
.end method

.method private initCloudStrings(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f0e009e

    .line 78
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f08021d

    .line 79
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0e016e

    .line 81
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 82
    invoke-virtual {v1, v2, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "${CLOUD_NAME}"

    .line 83
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f08021e

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 85
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0e009d

    .line 87
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0e016f

    .line 88
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "${CLOUD_LINK}"

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f08021f

    .line 89
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 90
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    new-instance p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)V

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initCommonViews()V
    .locals 5

    .line 53
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0800b9

    .line 54
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0e043d

    .line 55
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "${PRODUCT_NAME}"

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 57
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;)V

    const v2, 0x7f0800ba

    .line 61
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->settingsMenuCloseButton:Landroid/view/View;

    .line 62
    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->settingsMenuCloseButton:Landroid/view/View;

    const v4, 0x7f060108

    invoke-static {p0, v2, v4}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v2, 0x7f080555

    .line 65
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->gotoLicenseDocumentButton:Landroid/widget/LinearLayout;

    .line 66
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0e043c

    .line 68
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f080554

    .line 70
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 71
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f080220

    .line 73
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 74
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->initCloudStrings(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08021c

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 108
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b005c

    .line 109
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->setContentView(I)V

    .line 110
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->initCommonViews()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 125
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 126
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->comeBackFromReader:Z

    if-eqz v0, :cond_0

    .line 127
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->getRootViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 128
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->comeBackFromReader:Z

    :cond_0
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
