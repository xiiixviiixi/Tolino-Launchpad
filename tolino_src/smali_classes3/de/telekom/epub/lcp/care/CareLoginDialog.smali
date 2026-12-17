.class public Lde/telekom/epub/lcp/care/CareLoginDialog;
.super Landroid/app/Dialog;
.source "CareLoginDialog.java"


# instance fields
.field private careAuthProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

.field private careHint:Ljava/lang/String;

.field private passwordInputField:Landroid/widget/EditText;

.field private readerActivity:Landroid/app/Activity;

.field private usernameInputField:Landroid/widget/EditText;

.field private wrongPasswordOrUsernameError:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0f01a0

    .line 35
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 36
    check-cast p1, Landroid/app/Activity;

    iput-object p1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->readerActivity:Landroid/app/Activity;

    .line 37
    iput-object p2, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->careAuthProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    .line 38
    iput-object p3, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->careHint:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->passwordInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/app/Activity;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->readerActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/EditText;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->usernameInputField:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/lcp/care/CareLoginDialog;)Lorg/readium/sdk/lcp/CareAuthenticationProcessing;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->careAuthProcessing:Lorg/readium/sdk/lcp/CareAuthenticationProcessing;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/lcp/care/CareLoginDialog;)Landroid/widget/TextView;
    .locals 0

    .line 24
    iget-object p0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->wrongPasswordOrUsernameError:Landroid/widget/TextView;

    return-object p0
.end method

.method static getCareLoginDialog(Landroid/content/Context;Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)Lde/telekom/epub/lcp/care/CareLoginDialog;
    .locals 1

    .line 125
    new-instance v0, Lde/telekom/epub/lcp/care/CareLoginDialog;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/lcp/care/CareLoginDialog;-><init>(Landroid/content/Context;Lorg/readium/sdk/lcp/CareAuthenticationProcessing;Ljava/lang/String;)V

    return-object v0
.end method

.method private getInputFieldClickListenerWithErrorHandling()Landroid/view/View$OnClickListener;
    .locals 1

    .line 103
    new-instance v0, Lde/telekom/epub/lcp/care/CareLoginDialog$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/lcp/care/CareLoginDialog$4;-><init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V

    return-object v0
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f080273

    .line 52
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->careHint:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080279

    .line 54
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->wrongPasswordOrUsernameError:Landroid/widget/TextView;

    const v0, 0x7f080278

    .line 56
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->usernameInputField:Landroid/widget/EditText;

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->getInputFieldClickListenerWithErrorHandling()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080276

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->passwordInputField:Landroid/widget/EditText;

    .line 60
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->getInputFieldClickListenerWithErrorHandling()Landroid/view/View$OnClickListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080615

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/care/CareLoginDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/care/CareLoginDialog$1;-><init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080272

    .line 74
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/care/CareLoginDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/care/CareLoginDialog$2;-><init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080275

    .line 82
    invoke-virtual {p0, v0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/lcp/care/CareLoginDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/lcp/care/CareLoginDialog$3;-><init>(Lde/telekom/epub/lcp/care/CareLoginDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b007f

    .line 47
    invoke-virtual {p0, p1}, Lde/telekom/epub/lcp/care/CareLoginDialog;->setContentView(I)V

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/lcp/care/CareLoginDialog;->initViews()V

    return-void
.end method

.method onWrongPassphrase()V
    .locals 2

    .line 114
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->passwordInputField:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->usernameInputField:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/lcp/care/CareLoginDialog;->wrongPasswordOrUsernameError:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method
