.class public Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "DogearListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/book_overview/DogearListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DogearViewHolder"
.end annotation


# instance fields
.field date:Landroid/widget/TextView;

.field text:Landroid/widget/TextView;

.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter;Landroid/view/View;)V
    .locals 2

    .line 52
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;

    .line 53
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 54
    new-instance v0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;-><init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;Lde/telekom/epub/reader/book_overview/DogearListAdapter;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08021a

    .line 60
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$2;-><init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;Lde/telekom/epub/reader/book_overview/DogearListAdapter;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080291

    .line 68
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->date:Landroid/widget/TextView;

    const p1, 0x7f080295

    .line 69
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->text:Landroid/widget/TextView;

    return-void
.end method
