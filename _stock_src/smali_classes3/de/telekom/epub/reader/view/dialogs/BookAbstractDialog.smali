.class public Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;
.super Landroid/app/Dialog;
.source "BookAbstractDialog.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0f0111

    .line 16
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const p1, 0x7f0b0038

    .line 17
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->setContentView(I)V

    const p1, 0x7f08000e

    .line 19
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->renderHtmlText(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 21
    new-instance p1, Lde/telekom/epub/reader/view/dialogs/-$$Lambda$BookAbstractDialog$jr6TQPMgMP2J65fq62OHdSKBygo;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/view/dialogs/-$$Lambda$BookAbstractDialog$jr6TQPMgMP2J65fq62OHdSKBygo;-><init>(Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;)V

    const p2, 0x7f08025b

    .line 22
    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f080468

    .line 23
    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    .line 25
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->setCanceledOnTouchOutside(Z)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$new$0$BookAbstractDialog(Landroid/view/View;)V
    .locals 0

    .line 21
    invoke-virtual {p0}, Lde/telekom/epub/reader/view/dialogs/BookAbstractDialog;->dismiss()V

    return-void
.end method
