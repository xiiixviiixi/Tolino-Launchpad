.class public Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ChapterListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/book_overview/ChapterListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChapterEntryHolder"
.end annotation


# instance fields
.field private bookmark:Landroid/view/View;

.field private startPage:Landroid/widget/TextView;

.field final synthetic this$0:Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

.field private title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;Landroid/view/View;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->this$0:Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

    .line 115
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 116
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f08016d

    .line 117
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->title:Landroid/widget/TextView;

    const p1, 0x7f08016c

    .line 118
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->startPage:Landroid/widget/TextView;

    const p1, 0x7f08016e

    .line 119
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->bookmark:Landroid/view/View;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;
    .locals 0

    .line 108
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;
    .locals 0

    .line 108
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->startPage:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/view/View;
    .locals 0

    .line 108
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->bookmark:Landroid/view/View;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 124
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->this$0:Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

    invoke-static {v0}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->access$300(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;)Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->this$0:Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

    invoke-static {v0}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->access$400(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->getAdapterPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/menu/ChapterItem;

    .line 126
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->this$0:Lde/telekom/epub/reader/book_overview/ChapterListAdapter;

    invoke-static {v1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->access$300(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;)Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result v0

    invoke-interface {v1, p1, v0}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;->onChapterClicked(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
