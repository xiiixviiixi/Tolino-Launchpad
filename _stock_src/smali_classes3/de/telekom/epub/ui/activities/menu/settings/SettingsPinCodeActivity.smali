.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsPinCodeActivity.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final REQUESTCODE_KEYLOCK:I = 0x1


# instance fields
.field private keyLockChangePasswordButton:Landroid/widget/Button;

.field private keyLockOnOffButton:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private keyLockPasswordEnabled:Z

.field private keyLockStateTextView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockPasswordEnabled:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockOnOffButton:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method private initPasswordStates()V
    .locals 2

    .line 108
    invoke-static {p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_isLockPasswordEnabled(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockPasswordEnabled:Z

    if-nez v0, :cond_0

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockChangePasswordButton:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockStateTextView:Landroid/widget/TextView;

    const v1, 0x7f0e04e7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 113
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockChangePasswordButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockStateTextView:Landroid/widget/TextView;

    const v1, 0x7f0e04e8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 116
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockOnOffButton:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockPasswordEnabled:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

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

    .line 47
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0800ba

    .line 49
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f060108

    .line 50
    invoke-static {p0, p1, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 51
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected initViews()V
    .locals 4

    const v0, 0x7f08057f

    .line 60
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 61
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f0e04b7

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080580

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockStateTextView:Landroid/widget/TextView;

    const v0, 0x7f080581

    .line 64
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockOnOffButton:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 65
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 85
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SLIDESHOWDIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "disabling mKeyLockRadioButtonOn"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockOnOffButton:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setEnabled(Z)V

    :cond_0
    const v0, 0x7f08057e

    .line 90
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->keyLockChangePasswordButton:Landroid/widget/Button;

    .line 91
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initPasswordStates()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    .line 121
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 123
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initPasswordStates()V

    if-eqz p3, :cond_2

    const-string p1, "successful"

    .line 125
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    const-string p3, "changed"

    .line 128
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    const p1, 0x7f0e04af

    .line 129
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p3, "saved"

    .line 130
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f0e04b0

    .line 131
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    :goto_0
    move-object v3, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x1388

    const/4 v7, 0x0

    move-object v0, p0

    .line 133
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialogIconOnlySubmessage(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const p2, 0x7f0e02f8

    .line 135
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 136
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 40
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0127

    .line 41
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->setContentView(I)V

    const p1, 0x7f0e0523

    .line 42
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initTitle(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initViews()V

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
