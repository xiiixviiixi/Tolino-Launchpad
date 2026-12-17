.class public Lde/telekom/epub/ui/dialog/RotationDialog;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "RotationDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;,
        Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;
    }
.end annotation


# instance fields
.field private buttonLandscape:Landroid/widget/RadioButton;

.field private buttonLandscape180:Landroid/widget/RadioButton;

.field private buttonPortrait:Landroid/widget/RadioButton;

.field private currentOrientation:I

.field private final rotationChangeListener:Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 32
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x1

    .line 22
    iput p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->rotationChangeListener:Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/dialog/RotationDialog;)I
    .locals 0

    .line 17
    iget p0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/dialog/RotationDialog;I)I
    .locals 0

    .line 17
    iput p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/dialog/RotationDialog;I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/RotationDialog;->selectCurrentOrientation(I)V

    return-void
.end method

.method private clearOrientationSelection()V
    .locals 2

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonPortrait:Landroid/widget/RadioButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape180:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    return-void
.end method

.method private init()V
    .locals 2

    const v0, 0x7f0806f5

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$RotationDialog$ar-h0vxtXEWCI79Zcx5I8zv6TTs;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$RotationDialog$ar-h0vxtXEWCI79Zcx5I8zv6TTs;-><init>(Lde/telekom/epub/ui/dialog/RotationDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0806f1

    .line 63
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$RotationDialog$4uXdFZAvr705ftRwQGwRxPOH6Gw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$RotationDialog$4uXdFZAvr705ftRwQGwRxPOH6Gw;-><init>(Lde/telekom/epub/ui/dialog/RotationDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0806f4

    .line 69
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonPortrait:Landroid/widget/RadioButton;

    const v0, 0x7f0806f2

    .line 70
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape:Landroid/widget/RadioButton;

    const v0, 0x7f0806f3

    .line 71
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape180:Landroid/widget/RadioButton;

    .line 73
    new-instance v0, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/dialog/RotationDialog$RotationButtonOnClickListener;-><init>(Lde/telekom/epub/ui/dialog/RotationDialog;Lde/telekom/epub/ui/dialog/RotationDialog$1;)V

    .line 74
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonPortrait:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape180:Landroid/widget/RadioButton;

    invoke-virtual {v1, v0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private selectCurrentOrientation(I)V
    .locals 2

    .line 105
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/RotationDialog;->clearOrientationSelection()V

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v0, :cond_1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_0

    new-array p1, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 117
    iget v1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p1, v0

    const-string v0, "orientation dialog was opened with unknown orientation %d"

    invoke-static {v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 114
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape180:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 108
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonPortrait:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_0

    .line 111
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->buttonLandscape:Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method public synthetic lambda$init$0$RotationDialog(Landroid/view/View;)V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/RotationDialog;->dismiss()V

    return-void
.end method

.method public synthetic lambda$init$1$RotationDialog(Landroid/view/View;)V
    .locals 1

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->rotationChangeListener:Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;

    iget v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;->onRotationChanged(I)V

    .line 65
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/RotationDialog;->dismiss()V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 50
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onAttachedToWindow()V

    .line 51
    iget v0, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->selectCurrentOrientation(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 38
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 39
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/RotationDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b0152

    .line 40
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/RotationDialog;->setContentView(I)V

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/RotationDialog;->init()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 56
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onDetachedFromWindow()V

    .line 58
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/RotationDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public setCurrentSelectedOrientation(I)V
    .locals 0

    .line 45
    iput p1, p0, Lde/telekom/epub/ui/dialog/RotationDialog;->currentOrientation:I

    return-void
.end method
