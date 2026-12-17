.class public Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;
.super Landroid/app/Dialog;
.source "FeedbackLayerInfoDialog.java"


# static fields
.field public static final INFO_DEVICE:I = 0x1

.field public static final INFO_SCREENSHOT:I = 0x2

.field public static final IN_BOOK_MENU:I


# instance fields
.field private cancelButton:Landroid/view/View;

.field private closeButton:Landroid/view/View;

.field private deviceInfo:Landroid/widget/TextView;

.field private dialogTitle:Landroid/widget/TextView;

.field private nextButton:Landroid/widget/TextView;

.field private screenshotButton:Landroid/view/View;

.field private viewButton:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const v0, 0x7f0f0112

    .line 24
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const p1, 0x7f0b00af

    .line 25
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->setContentView(I)V

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->initViews()V

    return-void
.end method

.method private initViews()V
    .locals 1

    const v0, 0x7f0802f2

    .line 30
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dialogTitle:Landroid/widget/TextView;

    const v0, 0x7f0802f1

    .line 31
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    const v0, 0x7f0802f0

    .line 32
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->nextButton:Landroid/widget/TextView;

    const v0, 0x7f0802ef

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->closeButton:Landroid/view/View;

    const v0, 0x7f0802f4

    .line 34
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->viewButton:Landroid/view/View;

    const v0, 0x7f0802ee

    .line 35
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->cancelButton:Landroid/view/View;

    const v0, 0x7f080070

    .line 36
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->screenshotButton:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getCloseButton()Landroid/view/View;
    .locals 1

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->closeButton:Landroid/view/View;

    return-object v0
.end method

.method public getDeviceInfo()Landroid/widget/TextView;
    .locals 1

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    return-object v0
.end method

.method public getNextButton()Landroid/widget/TextView;
    .locals 1

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->nextButton:Landroid/widget/TextView;

    return-object v0
.end method

.method public getScreenshotButton()Landroid/view/View;
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->screenshotButton:Landroid/view/View;

    return-object v0
.end method

.method public synthetic lambda$setInfoType$0$FeedbackLayerInfoDialog(Landroid/view/View;)V
    .locals 0

    .line 54
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dismiss()V

    return-void
.end method

.method public setInfoType(I)V
    .locals 2

    .line 40
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->nextButton:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->viewButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->cancelButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->screenshotButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dialogTitle:Landroid/widget/TextView;

    const v1, 0x7f0e027a

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 64
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 59
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dialogTitle:Landroid/widget/TextView;

    const v1, 0x7f0e027c

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 60
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 47
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x400

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 48
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->dialogTitle:Landroid/widget/TextView;

    const v1, 0x7f0e0294

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 49
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    const v1, 0x7f0e0292

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 50
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 51
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->deviceInfo:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 52
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->viewButton:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 53
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->cancelButton:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 54
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->cancelButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$FeedbackLayerInfoDialog$PBzqCQBcX0yiYn3CNHLDRRuMkRQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$FeedbackLayerInfoDialog$PBzqCQBcX0yiYn3CNHLDRRuMkRQ;-><init>(Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->nextButton:Landroid/widget/TextView;

    const v1, 0x7f0e026d

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->nextButton:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method
