.class public Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "FontDialogListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontDialogListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FontEntryHolder"
.end annotation


# instance fields
.field private fontItemName:Landroid/widget/TextView;

.field private selectedIndicator:Landroid/view/View;

.field final synthetic this$0:Lde/telekom/epub/reader/menu/FontDialogListAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/menu/FontDialogListAdapter;Landroid/view/View;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->this$0:Lde/telekom/epub/reader/menu/FontDialogListAdapter;

    .line 63
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 64
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f08031c

    .line 65
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->fontItemName:Landroid/widget/TextView;

    const p1, 0x7f08031b

    .line 66
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->selectedIndicator:Landroid/view/View;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->fontItemName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->selectedIndicator:Landroid/view/View;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->this$0:Lde/telekom/epub/reader/menu/FontDialogListAdapter;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->access$200(Lde/telekom/epub/reader/menu/FontDialogListAdapter;)Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->this$0:Lde/telekom/epub/reader/menu/FontDialogListAdapter;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/FontDialogListAdapter;->access$200(Lde/telekom/epub/reader/menu/FontDialogListAdapter;)Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;->onFontClicked(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public setTypeFace(Landroid/graphics/Typeface;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 71
    iget-object v0, p0, Lde/telekom/epub/reader/menu/FontDialogListAdapter$FontEntryHolder;->fontItemName:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-void
.end method
