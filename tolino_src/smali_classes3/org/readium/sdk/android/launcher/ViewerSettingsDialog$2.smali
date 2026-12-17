.class Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;
.super Ljava/lang/Object;
.source "ViewerSettingsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

.field final synthetic val$columnGapText:Landroid/widget/EditText;

.field final synthetic val$fontSizeText:Landroid/widget/EditText;

.field final synthetic val$scrollGroup:Landroid/widget/RadioGroup;

.field final synthetic val$spreadGroup:Landroid/widget/RadioGroup;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$fontSizeText:Landroid/widget/EditText;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$columnGapText:Landroid/widget/EditText;

    iput-object p4, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$spreadGroup:Landroid/widget/RadioGroup;

    iput-object p5, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$scrollGroup:Landroid/widget/RadioGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private parseString(Ljava/lang/String;I)I
    .locals 2

    .line 149
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ViewerSettingsDialog"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p2
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 117
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    invoke-static {p1}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->access$000(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;)Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 118
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$fontSizeText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x64

    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->parseString(Ljava/lang/String;I)I

    .line 119
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$columnGapText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x14

    invoke-direct {p0, p1, p2}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->parseString(Ljava/lang/String;I)I

    .line 122
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$spreadGroup:Landroid/widget/RadioGroup;

    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    .line 123
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->spreadAuto:I

    if-ne p1, p2, :cond_0

    .line 124
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->AUTO:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    goto :goto_0

    .line 125
    :cond_0
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->spreadSingle:I

    if-ne p1, p2, :cond_1

    .line 126
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->SINGLE:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    goto :goto_0

    .line 127
    :cond_1
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->spreadDouble:I

    if-ne p1, p2, :cond_2

    .line 128
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->DOUBLE:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    .line 132
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->val$scrollGroup:Landroid/widget/RadioGroup;

    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    .line 133
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->scrollAuto:I

    if-ne p1, p2, :cond_3

    .line 134
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->AUTO:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    goto :goto_1

    .line 135
    :cond_3
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->scrollDocument:I

    if-ne p1, p2, :cond_4

    .line 136
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->DOCUMENT:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    goto :goto_1

    .line 137
    :cond_4
    sget p2, Lorg/readium/sdk/android/launcher/R$id;->scrollContinuous:I

    if-ne p1, p2, :cond_5

    .line 138
    sget-object p1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->CONTINUOUS:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    :cond_5
    :goto_1
    const/4 p1, 0x0

    .line 142
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->access$000(Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;)Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;->onViewerSettingsChange(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    .line 144
    :cond_6
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$2;->this$0:Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/ViewerSettingsDialog;->dismiss()V

    return-void
.end method
