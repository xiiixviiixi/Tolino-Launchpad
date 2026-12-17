.class public Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;
.super Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
.source "TelekomDeletion2AlertDialog.java"


# static fields
.field public static final CLOUD_DELETION:I = 0xb

.field public static final LOCAL_DELETION:I = 0xc


# instance fields
.field private button1:Lde/telekom/epub/ui/views/TelekomButton;

.field private final deletionOnClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private deliverableAreLocalOnly:Z

.field private message1:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZILandroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    const/4 p1, 0x0

    .line 26
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->deliverableAreLocalOnly:Z

    const p1, 0x7f0b00d2

    .line 37
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setContentView(I)V

    .line 38
    iput-object p4, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->deletionOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->deletionOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method


# virtual methods
.method public areDeliverablesLocalOnly()Z
    .locals 1

    .line 134
    iget-boolean v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->deliverableAreLocalOnly:Z

    return v0
.end method

.method public setCancelListener()V
    .locals 4

    const v0, 0x7f0803de

    .line 43
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 44
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803dd

    .line 45
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    .line 46
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e0180

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 47
    new-instance v2, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$1;-><init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    return-void
.end method

.method public setCloud()V
    .locals 4

    const v0, 0x7f0803e8

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    .line 60
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0163

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$2;-><init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0803e9

    .line 69
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->message1:Landroid/widget/TextView;

    .line 70
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e009e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 71
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->message1:Landroid/widget/TextView;

    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e0165

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "${CLOUD_NAME}"

    .line 72
    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setDeliverablesAreLocalOnly(Z)V
    .locals 0

    .line 129
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->deliverableAreLocalOnly:Z

    return-void
.end method

.method public setLocal()V
    .locals 3

    const v0, 0x7f0803e8

    .line 77
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    .line 78
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0164

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$3;-><init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0803e9

    .line 87
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->message1:Landroid/widget/TextView;

    .line 88
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0166

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setLocalAndCloud()V
    .locals 5

    const v0, 0x7f0803e8

    .line 93
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    .line 94
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0164

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->button1:Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$4;-><init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0803e9

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->message1:Landroid/widget/TextView;

    .line 104
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0166

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0803ec

    .line 106
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 107
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0803ea

    .line 109
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    .line 110
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e0163

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 111
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 112
    new-instance v2, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog$5;-><init>(Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0803eb

    .line 120
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 121
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0e009e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 122
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0e0165

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${CLOUD_NAME}"

    .line 123
    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 122
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
