.class public Lde/telekom/epub/reader/menu/FontDialog;
.super Landroid/app/Dialog;
.source "FontDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;,
        Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;
    }
.end annotation


# instance fields
.field private fontNames:[Ljava/lang/String;

.field private fontType:Ljava/lang/String;

.field private iDialogFontSelected:Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;)V
    .locals 1

    const v0, 0x7f0f01f3

    .line 22
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 24
    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/FontDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const p1, 0x7f0b0104

    .line 25
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/menu/FontDialog;->setContentView(I)V

    .line 26
    iput-object p2, p0, Lde/telekom/epub/reader/menu/FontDialog;->fontType:Ljava/lang/String;

    .line 27
    iput-object p3, p0, Lde/telekom/epub/reader/menu/FontDialog;->iDialogFontSelected:Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/reader/menu/FontDialog;->init()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/menu/FontDialog;)[Ljava/lang/String;
    .locals 0

    .line 15
    iget-object p0, p0, Lde/telekom/epub/reader/menu/FontDialog;->fontNames:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/menu/FontDialog;)Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;
    .locals 0

    .line 15
    iget-object p0, p0, Lde/telekom/epub/reader/menu/FontDialog;->iDialogFontSelected:Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;

    return-object p0
.end method

.method private init()V
    .locals 7

    const v0, 0x7f0804ef

    .line 33
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/FontDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/menu/FontDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/FontDialog$1;-><init>(Lde/telekom/epub/reader/menu/FontDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getDisplayNamesArrayForFontDialog()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/menu/FontDialog;->fontNames:[Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 40
    array-length v0, v0

    if-lez v0, :cond_0

    const v0, 0x7f080113

    .line 42
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/menu/FontDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    .line 43
    new-instance v1, Lde/telekom/epub/reader/menu/FontDialogListAdapter;

    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/FontDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/menu/FontDialog;->fontType:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/reader/menu/FontDialog;->fontNames:[Ljava/lang/String;

    new-instance v5, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;-><init>(Lde/telekom/epub/reader/menu/FontDialog;Lde/telekom/epub/reader/menu/FontDialog$1;)V

    invoke-direct {v1, v2, v3, v4, v5}, Lde/telekom/epub/reader/menu/FontDialogListAdapter;-><init>(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 44
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/FontDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    :cond_0
    return-void
.end method
