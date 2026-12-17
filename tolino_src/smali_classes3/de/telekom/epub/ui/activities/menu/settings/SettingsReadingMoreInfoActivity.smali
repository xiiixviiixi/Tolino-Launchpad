.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingsReadingMoreInfoActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public finishScreen()V
    .locals 1

    .line 37
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->finish()V

    const/4 v0, 0x1

    .line 38
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void
.end method

.method public initContentTitle()V
    .locals 2

    const v0, 0x7f0800b9

    .line 23
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e03a7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 24
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 25
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 26
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    const v1, 0x7f080512

    .line 33
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 17
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    const p1, 0x7f0b0129

    .line 18
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->setContentView(I)V

    .line 19
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->initContentTitle()V

    return-void
.end method
