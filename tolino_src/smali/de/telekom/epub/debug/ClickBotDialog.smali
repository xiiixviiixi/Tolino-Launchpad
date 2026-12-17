.class public Lde/telekom/epub/debug/ClickBotDialog;
.super Landroid/app/Dialog;
.source "ClickBotDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const v0, 0x7f0f01ad

    .line 24
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const v0, 0x7f0b0045

    .line 25
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/ClickBotDialog;->setContentView(I)V

    .line 26
    invoke-virtual {p0}, Lde/telekom/epub/debug/ClickBotDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 27
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog;->context:Landroid/content/Context;

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/debug/ClickBotDialog;->initCloseButton()V

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/debug/ClickBotDialog;->initClickerBot()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/debug/ClickBotDialog;)Landroid/content/Context;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/debug/ClickBotDialog;->context:Landroid/content/Context;

    return-object p0
.end method

.method private initClickerBot()V
    .locals 2

    const v0, 0x7f08017c

    .line 42
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/ClickBotDialog$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/ClickBotDialog$2;-><init>(Lde/telekom/epub/debug/ClickBotDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080177

    .line 82
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/ClickBotDialog$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/ClickBotDialog$3;-><init>(Lde/telekom/epub/debug/ClickBotDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initCloseButton()V
    .locals 2

    const v0, 0x7f08017b

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/debug/ClickBotDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/debug/ClickBotDialog$1;-><init>(Lde/telekom/epub/debug/ClickBotDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
