.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsExtendedActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;


# static fields
.field public static final REQUEST_CODE_SLEEP_SCREEN:I = 0x1


# instance fields
.field private contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

.field private final handleCustomPictureClick:Landroid/view/View$OnClickListener;

.field private presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

.field private radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

.field private radioGroupCustomSleepScreen:Landroid/widget/RadioGroup;

.field private sleepScreenLayout:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    .line 214
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$RbHDoEz5JAjHjN1AAJkOKKdXUQM;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$RbHDoEz5JAjHjN1AAJkOKKdXUQM;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->handleCustomPictureClick:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    return-object p0
.end method

.method static synthetic lambda$initBatteryLogView$18(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 335
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBatteryLogEnabledByCustomer(Z)V

    .line 336
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsBatteryLogEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$initGestureSettingsView$6(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 163
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomeGesture(Z)V

    .line 164
    invoke-static {p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    return-void
.end method

.method static synthetic lambda$null$15(Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 316
    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->deactivate()V

    const/4 p2, 0x0

    .line 317
    invoke-virtual {p0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 318
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private refreshSleepScreenOptions()V
    .locals 3

    .line 245
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 246
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSetting()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 248
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    const v2, 0x7f080219

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    if-ne v0, v1, :cond_1

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    const v2, 0x7f0803a2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 252
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->handleCustomPictureClick:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addDividerToPagingView()V
    .locals 3

    .line 352
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 353
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0601d4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 354
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 355
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f05005f

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public addViewToPagingView(Landroid/view/View;I)V
    .locals 3

    .line 344
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p2, p2

    .line 345
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 346
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initAutoShutDownView()Landroid/view/View;
    .locals 4

    .line 259
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0067

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080565

    .line 260
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    const v2, 0x7f080564

    .line 261
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 262
    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;

    invoke-direct {v3, p0, v2, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;Lde/telekom/epub/ui/views/TelekomSwitchButton;)V

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 272
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsPageAutoshutdownEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, 0x7f0e04a1

    .line 273
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const v3, 0x7f0e04a0

    .line 275
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsPageAutoshutdownEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    return-object v0
.end method

.method public initBatteryLogView()Landroid/view/View;
    .locals 3

    .line 330
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0061

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080568

    .line 331
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 332
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBatteryLogEnabledByCustomer()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 334
    sget-object v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$bgqrbBy3Q46716jNJXVMTkVWr6E;->INSTANCE:Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$bgqrbBy3Q46716jNJXVMTkVWr6E;

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public initCloudSyncView(Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 186
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0069

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08058c

    .line 187
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f08058b

    .line 188
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 189
    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$1ZroJcoK64YNge4bAL2t4VyX7zs;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$1ZroJcoK64YNge4bAL2t4VyX7zs;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAutoSyncDisabled()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    .line 201
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-object v0
.end method

.method public initDefaultSettingsView()Landroid/view/View;
    .locals 3

    .line 283
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0071

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 284
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f080589

    .line 285
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0e04c7

    .line 286
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    const v1, 0x7f08058a

    .line 287
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0e04c6

    .line 288
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    :cond_0
    const v1, 0x7f080588

    .line 291
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 292
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$_g_cD_8BL3X6J-02ttnK6V36f4Y;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$_g_cD_8BL3X6J-02ttnK6V36f4Y;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public initGestureSettingsView()Landroid/view/View;
    .locals 3

    .line 148
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0062

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 149
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v1

    if-nez v1, :cond_0

    const v1, 0x7f0803b2

    .line 150
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const v1, 0x7f080571

    .line 153
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 154
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLightGestureOn()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 155
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$pzT5qQCZKKXwzttL4O_-NhSG1zs;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$pzT5qQCZKKXwzttL4O_-NhSG1zs;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v1, 0x7f08056e

    .line 160
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 161
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeGestureOn()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 162
    sget-object v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$QbH318K-8hgd7pNVHV6du8rQBXc;->INSTANCE:Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$QbH318K-8hgd7pNVHV6du8rQBXc;

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public initNightModeView()Landroid/view/View;
    .locals 3

    .line 134
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b006e

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08057a

    .line 135
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 136
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 137
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$EDLsW8kcgEdpbYEftN5HwuohYBc;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$EDLsW8kcgEdpbYEftN5HwuohYBc;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Lde/telekom/epub/ui/views/TelekomSwitchButton;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public initPagingView()V
    .locals 3

    const v0, 0x7f08034c

    .line 82
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08034d

    .line 83
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 85
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$3rKSHjyKa5xqAiyoI_tBiCrkvVg;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$3rKSHjyKa5xqAiyoI_tBiCrkvVg;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$-LpxsOmCJpWaqtG4pJFHCFHvD-Y;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$-LpxsOmCJpWaqtG4pJFHCFHvD-Y;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08056c

    .line 88
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    .line 89
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception()V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    return-void
.end method

.method public initShopModeView()Landroid/view/View;
    .locals 3

    .line 306
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0064

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080585

    .line 307
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 308
    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->isActive()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 309
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$v1k4eGY0p2V7N_-KNEDj7bHnMGE;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$v1k4eGY0p2V7N_-KNEDj7bHnMGE;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public initSleepScreenView()Landroid/view/View;
    .locals 4

    .line 219
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0073

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    const v1, 0x7f0801e0

    .line 220
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    const v1, 0x7f080621

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioGroupCustomSleepScreen:Landroid/widget/RadioGroup;

    .line 222
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 224
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const v2, 0x7f0e05a5

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 225
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    const v3, 0x7f080622

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 226
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->refreshSleepScreenOptions()V

    .line 228
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioGroupCustomSleepScreen:Landroid/widget/RadioGroup;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Lde/telekom/epub/application/ApplicationPreferencesManager;)V

    invoke-virtual {v1, v2}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->sleepScreenLayout:Landroid/view/View;

    return-object v0
.end method

.method public initTimeoutView(Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 171
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0072

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080591

    .line 172
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f080590

    .line 173
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 174
    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$koO9sFr-g5WJdRi8z6Nv29tm82c;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$koO9sFr-g5WJdRi8z6Nv29tm82c;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public initTitle(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0800b9

    .line 73
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 74
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800ba

    .line 75
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f060108

    .line 76
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 77
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$ohdWZjQinxtKk8IrXdVuBx6RT-I;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$ohdWZjQinxtKk8IrXdVuBx6RT-I;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public initVisualImpairedModeView()Landroid/view/View;
    .locals 3

    .line 121
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0077

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f08059d

    .line 122
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 123
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v2

    .line 124
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 125
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$4QI-BGb7Qo0vOPcqt9WCCRcIqeI;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$4QI-BGb7Qo0vOPcqt9WCCRcIqeI;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Lde/telekom/epub/ui/views/TelekomSwitchButton;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method public synthetic lambda$initAutoShutDownView$13$SettingsExtendedActivity(Landroid/widget/TextView;Lde/telekom/epub/ui/views/TelekomSwitchButton;Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p4, :cond_0

    const p3, 0x7f0e04a1

    .line 264
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const p3, 0x7f0e04a0

    .line 266
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 268
    :goto_0
    invoke-virtual {p2, p4}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 269
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsPageAutoShutdownEnabled(Z)V

    .line 270
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, p4}, Lde/telekom/epub/utils/ScreenHelper;->setAutoShutdown(Landroid/content/ContentResolver;Z)V

    return-void
.end method

.method public synthetic lambda$initCloudSyncView$10$SettingsExtendedActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 189
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$w0mFnQN_PQ_o_xyy4ZXE2FyxUys;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$w0mFnQN_PQ_o_xyy4ZXE2FyxUys;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;)V

    invoke-virtual {p2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleCloudSyncButtonClicked(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;)V

    return-void
.end method

.method public synthetic lambda$initDefaultSettingsView$14$SettingsExtendedActivity(Landroid/view/View;)V
    .locals 0

    .line 293
    invoke-static {}, Landroid/app/ActivityManager;->isUserAMonkey()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 296
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 297
    invoke-static {p0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDeviceResetDialog(Lde/telekom/epub/ui/activities/BaseActivity;)Landroid/app/Dialog;

    move-result-object p1

    .line 298
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public synthetic lambda$initGestureSettingsView$5$SettingsExtendedActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 156
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLightGesture(Z)V

    .line 157
    invoke-static {p0, p2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setLightGestureState(Landroid/content/Context;Z)V

    return-void
.end method

.method public synthetic lambda$initNightModeView$4$SettingsExtendedActivity(Lde/telekom/epub/ui/views/TelekomSwitchButton;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 138
    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 139
    invoke-static {p3}, Lde/telekom/epub/utils/ScreenHelper;->setNightMode(Z)V

    .line 140
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefNightmodeEnabled(Z)V

    .line 141
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const p2, 0x7f080558

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public synthetic lambda$initPagingView$1$SettingsExtendedActivity(Landroid/view/View;)V
    .locals 0

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleNextPageRequest()V

    return-void
.end method

.method public synthetic lambda$initPagingView$2$SettingsExtendedActivity(Landroid/view/View;)V
    .locals 0

    .line 86
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handlePreviousPageRequest()V

    return-void
.end method

.method public synthetic lambda$initShopModeView$17$SettingsExtendedActivity(Landroid/widget/CheckBox;Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p3, :cond_0

    .line 311
    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->activate()V

    .line 313
    new-instance p2, Lde/telekom/epub/ui/PosMode/DemoMode;

    new-instance p3, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$nC-wLi8jNS71ksWXLRnFQ7Hu49c;

    invoke-direct {p3, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$nC-wLi8jNS71ksWXLRnFQ7Hu49c;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/CheckBox;)V

    invoke-direct {p2, p0, p3}, Lde/telekom/epub/ui/PosMode/DemoMode;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;)V

    goto :goto_0

    .line 321
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/PosMode/DemoMode;->deactivate()V

    :goto_0
    return-void
.end method

.method public synthetic lambda$initSleepScreenView$12$SettingsExtendedActivity(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/widget/RadioGroup;I)V
    .locals 1

    .line 229
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f080219

    if-ne p3, p2, :cond_0

    const/4 p2, 0x0

    .line 231
    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 232
    invoke-static {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const p2, 0x7f0803a2

    if-ne p3, p2, :cond_1

    const/4 p2, 0x1

    .line 234
    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 235
    invoke-static {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    const p1, 0x7f0801e0

    if-ne p3, p1, :cond_2

    .line 237
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->radioButtonCustomSleepScreen:Landroid/widget/RadioButton;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->handleCustomPictureClick:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public synthetic lambda$initTimeoutView$8$SettingsExtendedActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 175
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$D2ryUG3A5EZVVZaiFcVhvXsN6-I;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$D2ryUG3A5EZVVZaiFcVhvXsN6-I;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;)V

    invoke-virtual {p2, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleScreenTimeoutButtonPenetrated(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;)V

    return-void
.end method

.method public synthetic lambda$initTitle$0$SettingsExtendedActivity(Landroid/view/View;)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$initVisualImpairedModeView$3$SettingsExtendedActivity(Lde/telekom/epub/ui/views/TelekomSwitchButton;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 126
    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 127
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleVisualImpairedModeCheckedChanged(Z)V

    return-void
.end method

.method public synthetic lambda$new$11$SettingsExtendedActivity(Landroid/view/View;)V
    .locals 1

    .line 215
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/menu/settings/SleepScreenSelectionActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public synthetic lambda$null$16$SettingsExtendedActivity(Landroid/widget/CheckBox;)V
    .locals 10

    .line 313
    new-instance v6, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$HUoOlP2A_7ow6n6iOgQHVjGFVxs;

    invoke-direct {v6, p1}, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$HUoOlP2A_7ow6n6iOgQHVjGFVxs;-><init>(Landroid/widget/CheckBox;)V

    const-string v1, "Error"

    const-string v2, "A problem occured with the Pos mode config"

    const-string v3, ""

    const-string v4, ""

    const-string v5, "Ok"

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 319
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public synthetic lambda$null$7$SettingsExtendedActivity(Landroid/widget/TextView;I)V
    .locals 2

    .line 176
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getTimeoutText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 177
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const-string v0, "SCREEN_OFF_TIMEOUT:=%s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "screen_off_timeout"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method public synthetic lambda$null$9$SettingsExtendedActivity(Landroid/widget/TextView;I)V
    .locals 1

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->getCloudSyncMenuItemText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setCloudSyncState(I)V

    if-nez p2, :cond_0

    .line 193
    invoke-static {}, Lde/telekom/epub/business/AutoSyncManager;->abortAutoSync()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 195
    invoke-static {p1}, Lde/telekom/epub/business/AutoSyncManager;->triggerAutoSync(Z)V

    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 208
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 210
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->refreshSleepScreenOptions()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 53
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b011b

    .line 54
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->setContentView(I)V

    .line 55
    new-instance p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;-><init>(Lde/telekom/epub/ui/activities/menu/settings/ISettingsExtendedView;Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->presenter:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    .line 56
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->handleOnCreate()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 67
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 68
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 61
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 62
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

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

.method public removeAllViews()V
    .locals 1

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->contentArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->removeAllViews()V

    return-void
.end method

.method public setNavigationArrowLeftVisibility(I)V
    .locals 1

    const v0, 0x7f08034d

    .line 111
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setNavigationArrowRightVisibility(I)V
    .locals 1

    const v0, 0x7f08034c

    .line 116
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setNavigationBarLabel(II)V
    .locals 3

    const v0, 0x7f08058f

    .line 105
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 106
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const p1, 0x7f0e04b1

    invoke-virtual {p0, p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 367
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
