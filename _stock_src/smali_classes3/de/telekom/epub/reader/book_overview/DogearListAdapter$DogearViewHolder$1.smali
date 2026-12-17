.class Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;
.super Ljava/lang/Object;
.source "DogearListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;-><init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

.field final synthetic val$this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;Lde/telekom/epub/reader/book_overview/DogearListAdapter;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;->this$1:Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    iput-object p2, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;->val$this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 57
    iget-object p1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;->this$1:Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    iget-object p1, p1, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;

    invoke-static {p1}, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->access$100(Lde/telekom/epub/reader/book_overview/DogearListAdapter;)Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;->this$1:Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    iget-object v0, v0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->this$0:Lde/telekom/epub/reader/book_overview/DogearListAdapter;

    invoke-static {v0}, Lde/telekom/epub/reader/book_overview/DogearListAdapter;->access$000(Lde/telekom/epub/reader/book_overview/DogearListAdapter;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder$1;->this$1:Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;

    invoke-virtual {v1}, Lde/telekom/epub/reader/book_overview/DogearListAdapter$DogearViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/Dogear;

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/book_overview/DogearListAdapter$IDogearClickHandler;->onDogearClicked(Lde/telekom/epub/reader/model/Dogear;)V

    return-void
.end method
