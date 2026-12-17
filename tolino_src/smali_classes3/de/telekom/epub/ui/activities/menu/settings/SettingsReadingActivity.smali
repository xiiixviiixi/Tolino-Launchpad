.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsReadingActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/menu/settings/ISettingsReadingActivity;


# static fields
.field public static final HOME_BUTTON_SETTING_OPTION_BACK_TO_HOME:I = 0x0

.field public static final HOME_BUTTON_SETTING_OPTION_DISABLED:I = 0x3

.field public static final HOME_BUTTON_SETTING_OPTION_HOLD_BACK_TO_HOME:I = 0x2


# instance fields
.field private presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

.field private vp:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 17
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->vp:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;
    .locals 0

    .line 17
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;
    .locals 0

    .line 17
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    return-object p1
.end method

.method private initOnPageChanged()V
    .locals 2

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->vp:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 112
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->onKeyEvent(Landroid/view/KeyEvent;Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 117
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public finishScreen()V
    .locals 0

    .line 147
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->finish()V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initMenuTitle(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0800b9

    .line 127
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 128
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800ba

    .line 130
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f060108

    .line 131
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 132
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$6;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 30
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0128

    .line 31
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->setContentView(I)V

    .line 32
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060111

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    const v0, 0x7f08070e

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->vp:Landroidx/viewpager/widget/ViewPager;

    .line 34
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;I)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 106
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 107
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 90
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 91
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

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

.method public setAdapter(Lde/telekom/epub/ui/pageable/EpdViewPagerAdapter;)V
    .locals 1

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->vp:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method

.method public showScreenRefreshSettingsDialog(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;I)V
    .locals 1

    .line 142
    new-instance v0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;I)V

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->show()V

    return-void
.end method

.method public updatePagingBar(ZZIZ)V
    .locals 0

    const p2, 0x7f0800e0

    .line 46
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 47
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->updatePagingBarText(I)V

    const p1, 0x7f0800e3

    .line 49
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0800e2

    .line 56
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$3;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->initOnPageChanged()V

    return-void
.end method

.method public updatePagingBarText(I)V
    .locals 2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->vp:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f0800e1

    .line 85
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
