.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsTimeActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V
    .locals 0

    .line 22
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->forceCtmReInitialization()V

    return-void
.end method

.method private initViews()V
    .locals 4

    const/4 v0, 0x0

    .line 46
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f08055c

    .line 47
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const v0, 0x7f08056b

    .line 49
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 50
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080595

    .line 56
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 57
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08055f

    .line 65
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 66
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoTime()Z

    move-result v2

    xor-int/lit8 v3, v2, 0x1

    .line 67
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 69
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 70
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;Landroid/widget/Button;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initTitle(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0800b9

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800ba

    .line 35
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f060108

    .line 36
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 37
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 26
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b012a

    .line 27
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->setContentView(I)V

    const p1, 0x7f0e0525

    .line 28
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->initTitle(Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimeActivity;->initViews()V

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
