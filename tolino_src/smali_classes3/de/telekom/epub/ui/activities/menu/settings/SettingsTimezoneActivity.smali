.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsTimezoneActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;
    }
.end annotation


# instance fields
.field private mPagingView:Lde/telekom/epub/ui/views/PagingView;

.field mSelectedTimeZone:Ljava/lang/String;

.field private mTimeZoneListAdapter:Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mSelectedTimeZone:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mTimeZoneListAdapter:Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    return-object p0
.end method

.method private initCommonViews()V
    .locals 5

    const v0, 0x7f0800b9

    .line 76
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 77
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e054f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 79
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 80
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$BackClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 81
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f0800be

    .line 82
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f0e0085

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 84
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$ApplyButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    .line 85
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f0800c2

    .line 89
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 90
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x3

    const v4, 0x7f0800b8

    .line 92
    invoke-virtual {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 93
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05001d

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    const v0, 0x7f0800e6

    .line 96
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 98
    new-instance v0, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mTimeZoneListAdapter:Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    .line 99
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f090029

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-virtual {v1, v0, v3}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 105
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->setRightTimezoneAndGoToRightPage()V

    return-void
.end method

.method private setRightTimezoneAndGoToRightPage()V
    .locals 2

    .line 156
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mSelectedTimeZone:Ljava/lang/String;

    .line 158
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mTimeZoneListAdapter:Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->setSelectedTimeZoneByTimeZoneId(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mTimeZoneListAdapter:Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    invoke-virtual {v1}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getSelectedTimeZoneElement()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->gotoElement(I)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805f0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 114
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b012c

    .line 115
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->setContentView(I)V

    .line 116
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->initCommonViews()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 121
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 122
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 127
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 128
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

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
