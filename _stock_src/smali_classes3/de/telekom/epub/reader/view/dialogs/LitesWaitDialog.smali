.class public Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;
.super Ljava/lang/Object;
.source "LitesWaitDialog.java"


# instance fields
.field private context:Landroid/content/Context;

.field private dialog:Landroid/app/Dialog;

.field private longWaitDialog:Landroid/app/Dialog;

.field private longWaitHandler:Landroid/os/Handler;

.field private onCancelBookOpen:Landroid/content/DialogInterface$OnClickListener;

.field private showLongWaitDialogRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->onCancelBookOpen:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/content/Context;
    .locals 0

    .line 17
    iget-object p0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/app/Dialog;
    .locals 0

    .line 17
    iget-object p0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 17
    iput-object p1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)Landroid/content/DialogInterface$OnClickListener;
    .locals 0

    .line 17
    iget-object p0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->onCancelBookOpen:Landroid/content/DialogInterface$OnClickListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->handleLongWaitDialog()V

    return-void
.end method

.method private handleLongWaitDialog()V
    .locals 4

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitHandler:Landroid/os/Handler;

    .line 58
    new-instance v0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog$1;-><init>(Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;)V

    iput-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->showLongWaitDialogRunnable:Ljava/lang/Runnable;

    .line 73
    iget-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x4650

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private runDotAnimation(Landroid/widget/ImageView;)V
    .locals 2

    .line 48
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    const v1, 0x7f070147

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 49
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 50
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    .line 51
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result p1

    if-nez p1, :cond_0

    .line 52
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method public dismissDialog()V
    .locals 3

    .line 81
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 85
    :cond_0
    iput-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitDialog:Landroid/app/Dialog;

    .line 87
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->longWaitHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->showLongWaitDialogRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 89
    iput-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    .line 90
    iput-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 77
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public showDialog()V
    .locals 2

    .line 34
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    .line 36
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 37
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 38
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0b00dc

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 40
    iget-object v0, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    const v1, 0x7f0801df

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 41
    iget-object v1, p0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 42
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->runDotAnimation(Landroid/widget/ImageView;)V

    .line 43
    invoke-direct {p0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->handleLongWaitDialog()V

    :cond_0
    return-void
.end method
