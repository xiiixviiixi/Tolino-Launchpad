.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsPagingButtonsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;


# instance fields
.field private presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    return-object p0
.end method


# virtual methods
.method public endView()V
    .locals 0

    .line 108
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->finish()V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080553

    return v0
.end method

.method public handleOrientationChange(I)V
    .locals 7

    const v0, 0x7f08041f

    const v1, 0x7f08041e

    const v2, 0x7f080421

    const v3, 0x7f080420

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/16 v6, 0x9

    if-ne p1, v6, :cond_0

    .line 94
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 95
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 96
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 97
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    if-ne p1, v6, :cond_1

    .line 99
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 100
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 101
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 102
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public initLowerPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f080425

    .line 76
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f080424

    .line 77
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f080423

    .line 78
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$4;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initPageButtonInvertView(Z)V
    .locals 2

    const v0, 0x7f0805ec

    .line 50
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f08057c

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 52
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 58
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    return-void
.end method

.method public initTitle(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0800b9

    .line 36
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800ba

    .line 38
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f060108

    .line 39
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 40
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initUpperPageButtonLongPressFunctionView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f08068b

    .line 63
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f08068a

    .line 64
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f080689

    .line 65
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$3;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 28
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0125

    .line 29
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->setContentView(I)V

    .line 30
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    invoke-direct {p1, p0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;-><init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsPagingButtonView;Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    .line 31
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->onHandleViewCreation()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 113
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 114
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;ZZ)V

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

.method public showDialogView(Landroid/app/Dialog;)V
    .locals 0

    .line 88
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
