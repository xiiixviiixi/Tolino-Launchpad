.class public Lde/telekom/epub/reader/book_overview/ChapterListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ChapterListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;,
        Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private chapterItemClickListener:Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;

.field private chapterList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private hidePageNumber:Z

.field private readingPosition:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;ILde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;I",
            "Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;",
            ")V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->readingPosition:I

    .line 25
    iput-boolean v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->hidePageNumber:Z

    .line 29
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->context:Landroid/content/Context;

    .line 30
    invoke-direct {p0, p2}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->getFilteredChapterList(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    .line 31
    iput p3, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->readingPosition:I

    .line 32
    iput-object p4, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterItemClickListener:Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;)Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterItemClickListener:Lde/telekom/epub/reader/book_overview/ChapterListAdapter$IChapterItemClickListener;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 19
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    return-object p0
.end method

.method private getChapterHierarchyLevel(Lde/telekom/epub/reader/menu/ChapterItem;)I
    .locals 1

    .line 100
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060314

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    mul-int/lit8 p1, p1, 0x0

    return p1
.end method

.method private getFilteredChapterList(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/menu/ChapterItem;

    .line 41
    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/ChapterItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private isChapterCurrentReadingPosition(II)Z
    .locals 1

    .line 84
    iget v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->readingPosition:I

    if-lt v0, p1, :cond_0

    if-gt v0, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 89
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 19
    check-cast p1, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->onBindViewHolder(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;I)V
    .locals 6

    .line 63
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/menu/ChapterItem;

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ChapterItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/menu/ChapterItem;

    invoke-virtual {v1}, Lde/telekom/epub/reader/menu/ChapterItem;->getStartPage()I

    move-result v1

    .line 65
    iget-object v2, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/menu/ChapterItem;

    invoke-virtual {v2}, Lde/telekom/epub/reader/menu/ChapterItem;->getEndPage()I

    move-result v2

    add-int/lit8 v3, v1, 0x1

    .line 67
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 68
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$100(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v4, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->hidePageNumber:Z

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, v3

    :goto_0
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    invoke-direct {p0, v1, v2}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->isChapterCurrentReadingPosition(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$200(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 74
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_1

    .line 76
    :cond_1
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$200(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 79
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->chapterList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/reader/menu/ChapterItem;

    invoke-direct {p0, p2}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->getChapterHierarchyLevel(Lde/telekom/epub/reader/menu/ChapterItem;)I

    move-result p2

    .line 80
    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v1

    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v2

    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;->access$000(Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result p1

    invoke-virtual {v0, p2, v1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 19
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;
    .locals 2

    .line 54
    iget-object p2, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b003e

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 57
    new-instance p2, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/reader/book_overview/ChapterListAdapter$ChapterEntryHolder;-><init>(Lde/telekom/epub/reader/book_overview/ChapterListAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setPageNumberHidden(Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/reader/book_overview/ChapterListAdapter;->hidePageNumber:Z

    return-void
.end method
