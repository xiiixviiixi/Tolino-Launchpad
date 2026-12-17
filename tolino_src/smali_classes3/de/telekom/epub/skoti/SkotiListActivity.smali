.class public Lde/telekom/epub/skoti/SkotiListActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SkotiListActivity.java"


# instance fields
.field shouldOpenLibrary:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lde/telekom/epub/skoti/SkotiListActivity;->shouldOpenLibrary:Z

    return-void
.end method

.method private initViews()V
    .locals 3

    const v0, 0x7f08043c

    .line 61
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08043b

    .line 62
    invoke-virtual {p0, v1}, Lde/telekom/epub/skoti/SkotiListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 64
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isSkotiShopActive()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    .line 63
    :goto_0
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 65
    new-instance v2, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$urObCfwmGRhrZeUlqnJYTyrtj_M;

    invoke-direct {v2, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$urObCfwmGRhrZeUlqnJYTyrtj_M;-><init>(Lde/telekom/epub/skoti/SkotiListActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    new-instance v2, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$r_SzA7_i-svXWaozLBVTD17s7z0;

    invoke-direct {v2, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$r_SzA7_i-svXWaozLBVTD17s7z0;-><init>(Lde/telekom/epub/skoti/SkotiListActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f060108

    .line 73
    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 74
    invoke-static {p0, v0, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 96
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiListActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    .line 100
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public finishScreen()V
    .locals 1

    .line 78
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiListActivity;->finish()V

    const/4 v0, 0x1

    .line 79
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void
.end method

.method public initContentTitle()V
    .locals 2

    const v0, 0x7f0800b9

    .line 34
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0593

    .line 35
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 36
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 37
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 38
    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$JvXsYEPxAAfv1mm1tI9kf1GzvTc;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiListActivity$JvXsYEPxAAfv1mm1tI9kf1GzvTc;-><init>(Lde/telekom/epub/skoti/SkotiListActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initContentTitle$0$SkotiListActivity(Landroid/view/View;)V
    .locals 0

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiListActivity;->finishScreen()V

    return-void
.end method

.method public synthetic lambda$initViews$1$SkotiListActivity(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/skoti/SkotiListActivity;->shouldOpenLibrary:Z

    .line 67
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiWebShop(Landroid/content/Context;)V

    return-void
.end method

.method public synthetic lambda$initViews$2$SkotiListActivity(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 70
    iput-boolean p1, p0, Lde/telekom/epub/skoti/SkotiListActivity;->shouldOpenLibrary:Z

    const/4 p1, 0x0

    .line 71
    invoke-static {p0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 46
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0xe

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 51
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->storeRegistrationTime()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 52
    iget-boolean p1, p0, Lde/telekom/epub/skoti/SkotiListActivity;->shouldOpenLibrary:Z

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->openOnSuccess(Landroid/content/Context;ZLjava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/skoti/SkotiListActivity;->shouldOpenLibrary:Z

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 27
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0135

    .line 28
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiListActivity;->setContentView(I)V

    .line 29
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiListActivity;->initContentTitle()V

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiListActivity;->initViews()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 90
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->disposeAll()V

    .line 91
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 84
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 85
    invoke-static {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->portraitRotationListener(Landroid/app/Activity;)V

    return-void
.end method
