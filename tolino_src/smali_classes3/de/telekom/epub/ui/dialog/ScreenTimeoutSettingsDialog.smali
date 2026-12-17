.class public Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;
.super Landroid/app/Dialog;
.source "ScreenTimeoutSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;
    }
.end annotation


# static fields
.field public static final TIMEOUT_LEVEL_1:I = 0x493e0

.field public static final TIMEOUT_LEVEL_2:I = 0xdbba0

.field public static final TIMEOUT_LEVEL_3:I = 0x1b7740

.field public static final TIMEOUT_LEVEL_4:I = 0x36ee80

.field public static TIMEOUT_LEVEL_5:I


# instance fields
.field private activateButton:Landroid/widget/Button;

.field private cancelButton:Landroid/widget/Button;

.field private closeButton:Landroid/view/View;

.field private currentTimeout:I

.field private newTimeout:I

.field private timeoutChangedListener:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;

.field private timeoutLevel1MenuButton:Landroid/widget/RadioButton;

.field private timeoutLevel2MenuButton:Landroid/widget/RadioButton;

.field private timeoutLevel3MenuButton:Landroid/widget/RadioButton;

.field private timeoutLevel4MenuButton:Landroid/widget/RadioButton;

.field private timeoutLevel5MenuButton:Landroid/widget/RadioButton;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7fffffff

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    sput v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;I)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 100
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 101
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutChangedListener:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;

    .line 102
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->currentTimeout:I

    .line 103
    iput p3, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->newTimeout:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/Button;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->cancelButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/view/View;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel4MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel5MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I
    .locals 0

    .line 16
    iget p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->currentTimeout:I

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I
    .locals 0

    .line 16
    iput p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->currentTimeout:I

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->activateTimeoutButton(I)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)I
    .locals 0

    .line 16
    iget p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->newTimeout:I

    return p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;I)I
    .locals 0

    .line 16
    iput p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->newTimeout:I

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/Button;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->activateButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutChangedListener:Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel1MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel2MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;)Landroid/widget/RadioButton;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel3MenuButton:Landroid/widget/RadioButton;

    return-object p0
.end method

.method private activateTimeoutButton(I)V
    .locals 2

    const/4 v0, 0x1

    const v1, 0x493e0

    if-ne p1, v1, :cond_0

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel1MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_4

    .line 125
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_0
    const v1, 0xdbba0

    if-ne p1, v1, :cond_1

    .line 128
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel2MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_4

    .line 129
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_1
    const v1, 0x1b7740

    if-ne p1, v1, :cond_2

    .line 132
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel3MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_4

    .line 133
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    :cond_2
    const v1, 0x36ee80

    if-ne p1, v1, :cond_3

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel4MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_4

    .line 137
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 139
    :cond_3
    sget v1, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->TIMEOUT_LEVEL_5:I

    if-ne p1, v1, :cond_4

    .line 140
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel5MenuButton:Landroid/widget/RadioButton;

    if-eqz p1, :cond_4

    .line 141
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_4
    :goto_0
    return-void
.end method

.method private initDialogButtons()V
    .locals 2

    .line 148
    new-instance v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutDialogButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$1;)V

    const v1, 0x7f0805dc

    .line 149
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->closeButton:Landroid/view/View;

    .line 150
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805db

    .line 151
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->cancelButton:Landroid/widget/Button;

    .line 152
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805da

    .line 153
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->activateButton:Landroid/widget/Button;

    .line 154
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initRadioButtons()V
    .locals 2

    .line 159
    new-instance v0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$TimeoutMenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$1;)V

    const v1, 0x7f0805dd

    .line 160
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel1MenuButton:Landroid/widget/RadioButton;

    .line 161
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805de

    .line 163
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel2MenuButton:Landroid/widget/RadioButton;

    .line 164
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805df

    .line 166
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel3MenuButton:Landroid/widget/RadioButton;

    .line 167
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805e0

    .line 169
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel4MenuButton:Landroid/widget/RadioButton;

    .line 170
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805e1

    .line 172
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->timeoutLevel5MenuButton:Landroid/widget/RadioButton;

    .line 173
    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 112
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 113
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b0111

    .line 114
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->setContentView(I)V

    .line 116
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->initRadioButtons()V

    .line 117
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->initDialogButtons()V

    .line 118
    iget p1, p0, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->currentTimeout:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->activateTimeoutButton(I)V

    return-void
.end method
