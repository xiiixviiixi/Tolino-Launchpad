.class public Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;
.super Landroidx/fragment/app/DialogFragment;
.source "ViewerSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;
    }
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "ViewerSettingsDialog"


# instance fields
.field private mListener:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;

.field private mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    .line 66
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mListener:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;

    .line 67
    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;)Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;
    .locals 0

    .line 50
    iget-object p0, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mListener:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;

    return-object p0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 9

    .line 73
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    .line 77
    sget v1, Lorg/readium/sdk/android/launcher/R$layout;->viewer_settings:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 79
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->spreadSettings:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/RadioGroup;

    .line 80
    sget-object v1, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$3;->$SwitchMap$org$readium$sdk$android$launcher$model$ViewerSettings$SyntheticSpreadMode:[I

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->getSyntheticSpreadMode()Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    move-result-object v2

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->spreadSingle:I

    invoke-virtual {v6, v1}, Landroid/widget/RadioGroup;->check(I)V

    goto :goto_0

    .line 85
    :cond_1
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->spreadDouble:I

    invoke-virtual {v6, v1}, Landroid/widget/RadioGroup;->check(I)V

    goto :goto_0

    .line 82
    :cond_2
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->spreadAuto:I

    invoke-virtual {v6, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 92
    :goto_0
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->scrollSettings:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/RadioGroup;

    .line 93
    sget-object v1, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$3;->$SwitchMap$org$readium$sdk$android$launcher$model$ViewerSettings$ScrollMode:[I

    iget-object v5, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    invoke-virtual {v5}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->getScrollMode()Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v4, :cond_5

    if-eq v1, v3, :cond_4

    if-eq v1, v2, :cond_3

    goto :goto_1

    .line 101
    :cond_3
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->scrollContinuous:I

    invoke-virtual {v7, v1}, Landroid/widget/RadioGroup;->check(I)V

    goto :goto_1

    .line 98
    :cond_4
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->scrollDocument:I

    invoke-virtual {v7, v1}, Landroid/widget/RadioGroup;->check(I)V

    goto :goto_1

    .line 95
    :cond_5
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->scrollAuto:I

    invoke-virtual {v7, v1}, Landroid/widget/RadioGroup;->check(I)V

    .line 105
    :goto_1
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->fontSize:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/EditText;

    .line 106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    invoke-virtual {v3}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->getFontSize()F

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 108
    sget v1, Lorg/readium/sdk/android/launcher/R$id;->columnGap:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/EditText;

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->mOriginalSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;->getColumnGap()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 112
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lorg/readium/sdk/android/launcher/R$string;->settings:I

    .line 113
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v8, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;

    move-object v2, v8

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;-><init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;)V

    .line 114
    invoke-virtual {v0, v1, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    new-instance v2, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$1;

    invoke-direct {v2, p0}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$1;-><init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;)V

    .line 156
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 162
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    return-object p1
.end method
