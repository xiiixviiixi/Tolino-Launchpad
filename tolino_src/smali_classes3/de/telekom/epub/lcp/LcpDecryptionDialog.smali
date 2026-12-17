.class public Lde/telekom/epub/lcp/LcpDecryptionDialog;
.super Landroid/app/Dialog;
.source "LcpDecryptionDialog.java"


# instance fields
.field private hint:Ljava/lang/String;

.field private lcpPassphrase:Landroid/widget/EditText;

.field private listener:Lde/telekom/epub/lcp/LcpDecryptionHandler;

.field private wrongPasswordError:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 27
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 28
    iput-object p2, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->hint:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->listener:Lde/telekom/epub/lcp/LcpDecryptionHandler;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Landroid/widget/TextView;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->wrongPasswordError:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Landroid/widget/EditText;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->lcpPassphrase:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/lcp/LcpDecryptionDialog;)Lde/telekom/epub/lcp/LcpDecryptionHandler;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->listener:Lde/telekom/epub/lcp/LcpDecryptionHandler;

    return-object p0
.end method

.method public static getDecryptionDialog(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)Lde/telekom/epub/lcp/LcpDecryptionDialog;
    .locals 1

    .line 80
    new-instance v0, Lde/telekom/epub/lcp/LcpDecryptionDialog;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/lcp/LcpDecryptionDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/LcpDecryptionHandler;)V

    return-object v0
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f08027b

    .line 43
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->hint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080280

    .line 44
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->wrongPasswordError:Landroid/widget/TextView;

    const v0, 0x7f08027e

    .line 46
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->lcpPassphrase:Landroid/widget/EditText;

    .line 47
    new-instance v1, Lde/telekom/epub/lcp/LcpDecryptionDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/LcpDecryptionDialog$1;-><init>(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08027d

    .line 54
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/LcpDecryptionDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/LcpDecryptionDialog$2;-><init>(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08027a

    .line 61
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/LcpDecryptionDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/LcpDecryptionDialog$3;-><init>(Lde/telekom/epub/lcp/LcpDecryptionDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0080

    .line 38
    invoke-virtual {p0, p1}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->setContentView(I)V

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/lcp/LcpDecryptionDialog;->initViews()V

    return-void
.end method

.method public onWrongPassphrase()V
    .locals 2

    .line 70
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->lcpPassphrase:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/lcp/LcpDecryptionDialog;->wrongPasswordError:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
