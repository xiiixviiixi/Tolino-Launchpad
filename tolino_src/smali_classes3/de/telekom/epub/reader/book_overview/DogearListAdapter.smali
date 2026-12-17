.class public Lde/telekom/epub/reader/book_overview/DogearListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DogearListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;,
        Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private dogearList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Dogear;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/Dogear;",
            ">;",
            "Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;",
            ")V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->context:Landroid/content/Context;

    .line 24
    iput-object p2, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->dogearList:Ljava/util/List;

    .line 25
    iput-object p3, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->listener:Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/book_overview/DogearListAdapter;)Ljava/util/List;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->dogearList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/book_overview/DogearListAdapter;)Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;
    .locals 0

    .line 16
    iget-object p0, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->listener:Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 43
    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->dogearList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 16
    check-cast p1, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->onBindViewHolder(Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;I)V
    .locals 3

    .line 37
    iget-object v0, p1, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->text:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->dogearList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/model/Dogear;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Dogear;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object p1, p1, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->date:Landroid/widget/TextView;

    new-instance v0, Ljava/util/Date;

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->dogearList:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/reader/model/Dogear;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Dogear;->getModified()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0}, Ljava/util/Date;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 16
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;
    .locals 2

    .line 30
    iget-object p2, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b0091

    const/4 v1, 0x0

    .line 31
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 32
    new-instance p2, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;-><init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter;Landroid/view/View;)V

    return-object p2
.end method
