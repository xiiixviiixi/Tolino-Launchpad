.class public Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;
.super Landroid/app/Dialog;
.source "ScreenRefreshrateSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;
    }
.end annotation


# static fields
.field public static final REFRESHRATE_DEFAULT:I = 0x6

.field public static final REFRESHRATE_DEFAULT_REGAL:I = 0x3c

.field public static final REFRESHRATE_DEFAULT_REGAL_R:I = 0x7fffffff

.field public static final REFRESHRATE_LEVEL_1:I = 0x1

.field public static final REFRESHRATE_LEVEL_1_REGAL:I = 0x1

.field public static final REFRESHRATE_LEVEL_2:I = 0x2

.field public static final REFRESHRATE_LEVEL_2_REGAL:I = 0xa

.field public static final REFRESHRATE_LEVEL_3:I = 0x3

.field public static final REFRESHRATE_LEVEL_3_REGAL:I = 0x14

.field public static final REFRESHRATE_LEVEL_4:I = 0x4

.field public static final REFRESHRATE_LEVEL_4_REGAL:I = 0x28

.field public static final REFRESHRATE_LEVEL_5:I = 0x5

.field public static final REFRESHRATE_LEVEL_5_REGAL:I = 0x3c

.field public static final REFRESHRATE_LEVEL_6:I = 0x6

.field public static final REFRESHRATE_LEVEL_6_REGAL:I = 0x50

.field public static final REFRESHRATE_LEVEL_7:I = 0x7

.field public static final REFRESHRATE_LEVEL_7_REGAL:I = 0x64

.field public static final REFRESHRATE_LEVEL_8:I = 0x8

.field public static final REFRESHRATE_LEVEL_8_REGAL:I = 0x7fffffff


# instance fields
.field private activateButton:Landroid/widget/Button;

.field private cancelButton:Landroid/widget/Button;

.field private closeButton:Landroid/view/View;

.field private currentRefreshrate:I

.field private newRefreshrate:I

.field private refreshrate1MenuButton:Landroid/widget/RadioButton;

.field private refreshrate2MenuButton:Landroid/widget/RadioButton;

.field private refreshrate3MenuButton:Landroid/widget/RadioButton;

.field private refreshrate4MenuButton:Landroid/widget/RadioButton;

.field private refreshrate5MenuButton:Landroid/widget/RadioButton;

.field private refreshrate6MenuButton:Landroid/widget/RadioButton;

.field private refreshrate7MenuButton:Landroid/widget/RadioButton;

.field private refreshrate8MenuButton:Landroid/widget/RadioButton;

.field private final refreshrateChangedListener:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;I)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 27
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 28
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->currentRefreshrate:I

    .line 29
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->newRefreshrate:I

    .line 30
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrateChangedListener:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/Button;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->cancelButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/view/View;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I
    .locals 0

    .line 18
    iget p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->currentRefreshrate:I

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I
    .locals 0

    .line 18
    iput p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->currentRefreshrate:I

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->activateRefreshrateButton(I)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)I
    .locals 0

    .line 18
    iget p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->newRefreshrate:I

    return p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;I)I
    .locals 0

    .line 18
    iput p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->newRefreshrate:I

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/Button;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->activateButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrateChangedListener:Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$OnRefreshrateChangedListener;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method private activateRefreshrateButton(I)V
    .locals 2

    .line 166
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_REAGL_DEVICE()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    if-ne p1, v1, :cond_0

    .line 168
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 169
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_0
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 173
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_1
    const/16 v0, 0x14

    if-ne p1, v0, :cond_2

    .line 176
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 177
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_2
    const/16 v0, 0x28

    if-ne p1, v0, :cond_3

    .line 180
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 181
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_3
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_4

    .line 184
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 185
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_4
    const/16 v0, 0x50

    if-ne p1, v0, :cond_5

    .line 188
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 189
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_5
    const/16 v0, 0x64

    if-ne p1, v0, :cond_6

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 193
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto/16 :goto_0

    :cond_6
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_f

    .line 196
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 197
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_7
    if-ne p1, v1, :cond_8

    .line 203
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 204
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_8
    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    .line 207
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 208
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_9
    const/4 v0, 0x3

    if-ne p1, v0, :cond_a

    .line 211
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 212
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_a
    const/4 v0, 0x4

    if-ne p1, v0, :cond_b

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 216
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_b
    const/4 v0, 0x5

    if-ne p1, v0, :cond_c

    .line 219
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 220
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_c
    const/4 v0, 0x6

    if-ne p1, v0, :cond_d

    .line 223
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 224
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_d
    const/4 v0, 0x7

    if-ne p1, v0, :cond_e

    .line 227
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 228
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_e
    const/16 v0, 0x8

    if-ne p1, v0, :cond_f

    .line 231
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_f

    .line 232
    invoke-virtual {p1, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_f
    :goto_0
    return-void
.end method

.method private initDialogButtons()V
    .locals 2

    .line 240
    new-instance v0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateDialogButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$1;)V

    const v1, 0x7f0805d1

    .line 241
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->closeButton:Landroid/view/View;

    .line 242
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d0

    .line 243
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->cancelButton:Landroid/widget/Button;

    .line 244
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805cf

    .line 245
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->activateButton:Landroid/widget/Button;

    .line 246
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initRadioButtons()V
    .locals 5

    .line 251
    new-instance v0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$RefreshrateMenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog$1;)V

    const v1, 0x7f0805d2

    .line 252
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    .line 253
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d3

    .line 255
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    .line 256
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d4

    .line 258
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    .line 259
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d5

    .line 261
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    .line 262
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d6

    .line 264
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    .line 265
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d7

    .line 267
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    .line 268
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d8

    .line 270
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    .line 271
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805d9

    .line 273
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    .line 274
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e0541

    .line 277
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 278
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_REAGL_DEVICE()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 279
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_300_PPI_DEVICES()Z

    move-result v2

    .line 280
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e0532

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    .line 281
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e0534

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    .line 282
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e0536

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    .line 283
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e0538

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    const v3, 0x7f0e053a

    .line 285
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_0

    .line 287
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 289
    :cond_0
    iget-object v4, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v4, v3}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 290
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e053c

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    .line 291
    iget-object v3, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    const v4, 0x7f0e053e

    invoke-virtual {v3, v4}, Landroid/widget/RadioButton;->setText(I)V

    const v3, 0x7f0e0540

    .line 293
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v2, :cond_1

    .line 295
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 297
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 299
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate1MenuButton:Landroid/widget/RadioButton;

    const v3, 0x7f0e0531

    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setText(I)V

    .line 300
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate2MenuButton:Landroid/widget/RadioButton;

    const v3, 0x7f0e0533

    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setText(I)V

    .line 301
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate3MenuButton:Landroid/widget/RadioButton;

    const v3, 0x7f0e0535

    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setText(I)V

    .line 302
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate4MenuButton:Landroid/widget/RadioButton;

    const v3, 0x7f0e0537

    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setText(I)V

    .line 303
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate5MenuButton:Landroid/widget/RadioButton;

    const v3, 0x7f0e0539

    invoke-virtual {v2, v3}, Landroid/widget/RadioButton;->setText(I)V

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f0e053b

    .line 305
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 306
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate6MenuButton:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate7MenuButton:Landroid/widget/RadioButton;

    const v1, 0x7f0e053d

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setText(I)V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->refreshrate8MenuButton:Landroid/widget/RadioButton;

    const v1, 0x7f0e053f

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setText(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 39
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0110

    .line 40
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->setContentView(I)V

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->initRadioButtons()V

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->initDialogButtons()V

    .line 43
    iget p1, p0, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->currentRefreshrate:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenRefreshrateSettingsDialog;->activateRefreshrateButton(I)V

    return-void
.end method
