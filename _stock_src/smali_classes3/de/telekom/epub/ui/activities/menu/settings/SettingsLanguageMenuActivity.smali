.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsLanguageMenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private applyButton:Landroid/widget/Button;

.field private initialLanguage:Ljava/util/Locale;

.field private languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

.field private numberOfListElements:I

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 112
    const-class v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initialLanguage:Ljava/util/Locale;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Landroid/widget/Button;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->addDictionaryView(Lde/telekom/epub/ui/views/PagingView;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->checkApplyButtonState()V

    return-void
.end method

.method private addDictionaryView(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 3

    .line 202
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b006a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 203
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private applyOtherLanguageSpecificSettings()V
    .locals 3

    .line 121
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0509

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 122
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 128
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private checkApplyButtonState()V
    .locals 2

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    if-eqz v0, :cond_1

    .line 134
    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getSelectedItem()Ljava/util/Locale;

    move-result-object v0

    .line 135
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initialLanguage:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 138
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private initCommonViews()V
    .locals 5

    .line 169
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initTitle()V

    const v0, 0x7f0800ba

    .line 171
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 172
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 173
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f0800be

    .line 174
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    const v1, 0x7f0e0085

    .line 175
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f0800c2

    .line 180
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 181
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x3

    const v4, 0x7f0800b8

    .line 183
    invoke-virtual {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 184
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f05001d

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    const v0, 0x7f0800e6

    .line 187
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 188
    new-instance v0, Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->numberOfListElements:I

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;-><init>(Landroid/app/Activity;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    .line 189
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->numberOfListElements:I

    invoke-virtual {v1, v0, v3}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 191
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 192
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->languageListAdapter:Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    invoke-virtual {v1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getPositionOfSelectedElement()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->gotoElement(I)V

    .line 193
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->isFirstPage()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->isLastPage()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->reallyHideNavigationBar()V

    .line 196
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->checkApplyButtonState()V

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->addDictionaryView(Lde/telekom/epub/ui/views/PagingView;)V

    return-void
.end method

.method private initTitle()V
    .locals 6

    const v0, 0x7f0800b9

    .line 154
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 156
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, 0x7f0e0508

    if-eqz v1, :cond_0

    .line 157
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "/ "

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 160
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 162
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e0507

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 164
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initView()V
    .locals 1

    const v0, 0x7f0b0122

    .line 215
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->setContentView(I)V

    .line 216
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initialLanguage:Ljava/util/Locale;

    .line 217
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initCommonViews()V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805b1

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 226
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 227
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initView()V

    .line 228
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyOtherLanguageSpecificSettings()V

    .line 229
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 238
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 239
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090027

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->numberOfListElements:I

    .line 240
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->initView()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 245
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 246
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 251
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 252
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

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
