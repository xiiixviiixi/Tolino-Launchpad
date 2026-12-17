.class public Lde/telekom/epub/reader/menu/FontDialogListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "FontDialogListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;,
        Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private currentFont:Ljava/lang/String;

.field private fontNames:[Ljava/lang/String;

.field private iFontItemClickListener:Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 21
    iput-object p1, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->context:Landroid/content/Context;

    .line 22
    iput-object p3, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->fontNames:[Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->currentFont:Ljava/lang/String;

    .line 24
    iput-object p4, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->iFontItemClickListener:Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/menu/FontDialogListAdapter;)Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;
    .locals 0

    .line 13
    iget-object p0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->iFontItemClickListener:Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->fontNames:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 13
    check-cast p1, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->onBindViewHolder(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;I)V
    .locals 1

    .line 37
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->fontNames:[Ljava/lang/String;

    aget-object p2, v0, p2

    .line 38
    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->access$000(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    invoke-static {p2}, Lde/telekom/epub/reader/menu/FontSettings;->getFontByDisplayedName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->setTypeFace(Landroid/graphics/Typeface;)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->currentFont:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 42
    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->access$100(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 44
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->access$100(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 13
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;
    .locals 2

    .line 29
    iget-object p2, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b00b7

    const/4 v1, 0x0

    .line 30
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 32
    new-instance p2, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;-><init>(Lde/telekom/epub/reader/menu/FontDialogListAdapter;Landroid/view/View;)V

    return-object p2
.end method
