.class public Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;
.super Landroid/app/Dialog;
.source "ScreenCloudSyncSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;
    }
.end annotation


# static fields
.field public static final CLOUD_SYNC_L1_OFF:I = 0x0

.field public static final CLOUD_SYNC_L2_NEW_BOOKS:I = 0x1

.field public static final CLOUD_SYNC_L3_DOWNLOAD_ONLY:I = 0x2

.field public static final CLOUD_SYNC_L4_ALL:I = 0x3


# instance fields
.field private activateButton:Landroid/widget/Button;

.field private autoSyncAll:Landroid/widget/RadioButton;

.field private cancelButton:Landroid/widget/Button;

.field private closeButton:Landroid/view/View;

.field private final cloudSyncChangedListener:Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;

.field private currentCloudSyncOption:I

.field private newCloudSyncOption:I

.field private syncDownloadOnly:Landroid/widget/RadioButton;

.field private syncNewBooksOnly:Landroid/widget/RadioButton;

.field private syncOff:Landroid/widget/RadioButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;I)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 41
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 42
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->cloudSyncChangedListener:Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;

    .line 43
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    .line 44
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->newCloudSyncOption:I

    return-void
.end method

.method private activateCloudSyncRadioButton(I)V
    .locals 2

    .line 61
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAutoSyncDisabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_4

    if-eq p1, v0, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 77
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->autoSyncAll:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 74
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncDownloadOnly:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 71
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncNewBooksOnly:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 68
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncOff:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 119
    iget v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->activateCloudSyncRadioButton(I)V

    .line 120
    iget v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    iput v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->newCloudSyncOption:I

    .line 121
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->dismiss()V

    return-void
.end method

.method private initDialogButtons()V
    .locals 2

    const v0, 0x7f0805ca

    .line 83
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->closeButton:Landroid/view/View;

    const v0, 0x7f0805c9

    .line 84
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->cancelButton:Landroid/widget/Button;

    const v0, 0x7f0805c8

    .line 85
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->activateButton:Landroid/widget/Button;

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->closeButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$XRyiaUfldL72B2BxE8Kc1IfYqPQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$XRyiaUfldL72B2BxE8Kc1IfYqPQ;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->cancelButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$Z28gYUxjO-8jidpMrtGsnKY6TkI;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$Z28gYUxjO-8jidpMrtGsnKY6TkI;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->activateButton:Landroid/widget/Button;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$mr0oEJxrlbQ5JVU_DzNLacHZ0wg;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$mr0oEJxrlbQ5JVU_DzNLacHZ0wg;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initRadioButtons()V
    .locals 2

    const v0, 0x7f0805ce

    .line 92
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->autoSyncAll:Landroid/widget/RadioButton;

    const v0, 0x7f0805cd

    .line 93
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncDownloadOnly:Landroid/widget/RadioButton;

    const v0, 0x7f0805cc

    .line 94
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncNewBooksOnly:Landroid/widget/RadioButton;

    const v0, 0x7f0805cb

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncOff:Landroid/widget/RadioButton;

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->autoSyncAll:Landroid/widget/RadioButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$12fxqILWPUKYPbBUkIbYNNaU9-M;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$12fxqILWPUKYPbBUkIbYNNaU9-M;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncDownloadOnly:Landroid/widget/RadioButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$LlbelKznC0L3rYVrqQKAmfLmPo4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$LlbelKznC0L3rYVrqQKAmfLmPo4;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncNewBooksOnly:Landroid/widget/RadioButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$ZnwOaJzEU5Q7CsLAty0jfoJPpvk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$ZnwOaJzEU5Q7CsLAty0jfoJPpvk;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->syncOff:Landroid/widget/RadioButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$MfF5kMsPU9_m4IUH6a-vHmMDhRk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$ScreenCloudSyncSettingsDialog$MfF5kMsPU9_m4IUH6a-vHmMDhRk;-><init>(Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private selectOptionApply(I)V
    .locals 0

    .line 104
    iput p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->newCloudSyncOption:I

    .line 105
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->activateCloudSyncRadioButton(I)V

    return-void
.end method

.method private setNewOptionDismiss()V
    .locals 2

    .line 109
    iget v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    iget v1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->newCloudSyncOption:I

    if-eq v0, v1, :cond_0

    .line 110
    iput v1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->cloudSyncChangedListener:Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;

    if-eqz v0, :cond_0

    .line 112
    invoke-interface {v0, v1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog$OnCloudSyncChangedListener;->onCloudSyncChanged(I)V

    .line 115
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->dismiss()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$initDialogButtons$0$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->dismissDialog()V

    return-void
.end method

.method public synthetic lambda$initDialogButtons$1$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->dismissDialog()V

    return-void
.end method

.method public synthetic lambda$initDialogButtons$2$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->setNewOptionDismiss()V

    return-void
.end method

.method public synthetic lambda$initRadioButtons$3$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x3

    .line 97
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->selectOptionApply(I)V

    return-void
.end method

.method public synthetic lambda$initRadioButtons$4$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x2

    .line 98
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->selectOptionApply(I)V

    return-void
.end method

.method public synthetic lambda$initRadioButtons$5$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 99
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->selectOptionApply(I)V

    return-void
.end method

.method public synthetic lambda$initRadioButtons$6$ScreenCloudSyncSettingsDialog(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 100
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->selectOptionApply(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 52
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 53
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b010f

    .line 54
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->setContentView(I)V

    .line 55
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->initRadioButtons()V

    .line 56
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->initDialogButtons()V

    .line 57
    iget p1, p0, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->currentCloudSyncOption:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenCloudSyncSettingsDialog;->activateCloudSyncRadioButton(I)V

    return-void
.end method
