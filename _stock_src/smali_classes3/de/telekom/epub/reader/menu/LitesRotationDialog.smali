.class public Lde/telekom/epub/reader/menu/LitesRotationDialog;
.super Landroid/app/Dialog;
.source "LitesRotationDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;
    }
.end annotation


# instance fields
.field private currentOrientation:I

.field private landscape:Landroid/widget/RadioButton;

.field private newOrientation:I

.field private onRotationIconClicked:Landroid/view/View$OnClickListener;

.field private onRotationsShouldBeChanged:Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;

.field private portrait:Landroid/widget/RadioButton;

.field private reverseLandscape:Landroid/widget/RadioButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 36
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 32
    iput p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    const/4 p1, -0x1

    .line 33
    iput p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->newOrientation:I

    .line 37
    iput-object p2, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationsShouldBeChanged:Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I
    .locals 0

    .line 22
    iget p0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->newOrientation:I

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/menu/LitesRotationDialog;)I
    .locals 0

    .line 22
    iget p0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/menu/LitesRotationDialog;)Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationsShouldBeChanged:Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/menu/LitesRotationDialog;Landroid/widget/RadioButton;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->select(Landroid/widget/RadioButton;)V

    return-void
.end method

.method private getOnRotationClickListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 113
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationIconClicked:Landroid/view/View$OnClickListener;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lde/telekom/epub/reader/menu/LitesRotationDialog$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog$2;-><init>(Lde/telekom/epub/reader/menu/LitesRotationDialog;)V

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationIconClicked:Landroid/view/View$OnClickListener;

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationIconClicked:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method private handleShow()V
    .locals 1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->onRotationsShouldBeChanged:Lde/telekom/epub/reader/menu/LitesRotationDialog$OnRotationsShouldBeChanged;

    if-eqz v0, :cond_0

    .line 62
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method private initApplyButton()V
    .locals 2

    const v0, 0x7f0806f1

    .line 101
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog$1;-><init>(Lde/telekom/epub/reader/menu/LitesRotationDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initLandscape()V
    .locals 2

    const v0, 0x7f0806f2

    .line 80
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->landscape:Landroid/widget/RadioButton;

    .line 81
    iget v1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 82
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->landscape:Landroid/widget/RadioButton;

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->getOnRotationClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initPortrait()V
    .locals 4

    const v0, 0x7f0806f4

    .line 74
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->portrait:Landroid/widget/RadioButton;

    .line 75
    iget v1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 76
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->portrait:Landroid/widget/RadioButton;

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->getOnRotationClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initReversePortrait()V
    .locals 3

    const v0, 0x7f0806f3

    .line 86
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->reverseLandscape:Landroid/widget/RadioButton;

    .line 87
    iget v1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    const/16 v2, 0x8

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->reverseLandscape:Landroid/widget/RadioButton;

    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->getOnRotationClickListener()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 0

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->initPortrait()V

    .line 68
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->initLandscape()V

    .line 69
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->initReversePortrait()V

    .line 70
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->initApplyButton()V

    return-void
.end method

.method private select(Landroid/widget/RadioButton;)V
    .locals 2

    .line 92
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->portrait:Landroid/widget/RadioButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->landscape:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->reverseLandscape:Landroid/widget/RadioButton;

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 97
    invoke-virtual {p1}, Landroid/widget/RadioButton;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->setNewOrientation(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 42
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 43
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->requestWindowFeature(I)Z

    const v0, 0x7f0b0152

    .line 44
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->setContentView(I)V

    .line 45
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->setCanceledOnTouchOutside(Z)V

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->initViews()V

    return-void
.end method

.method public setNewOrientation(I)V
    .locals 1

    const v0, 0x7f0806f4

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const v0, 0x7f0806f2

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    .line 125
    :goto_0
    iput p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->newOrientation:I

    return-void
.end method

.method public show()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->handleShow()V

    return-void
.end method

.method public show(I)V
    .locals 0

    .line 56
    iput p1, p0, Lde/telekom/epub/reader/menu/LitesRotationDialog;->currentOrientation:I

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/LitesRotationDialog;->handleShow()V

    return-void
.end method
