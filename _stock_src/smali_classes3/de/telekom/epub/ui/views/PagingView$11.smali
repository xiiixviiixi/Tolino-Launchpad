.class Lde/telekom/epub/ui/views/PagingView$11;
.super Landroid/database/DataSetObserver;
.source "PagingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 0

    .line 921
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$11;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 925
    invoke-super {p0}, Landroid/database/DataSetObserver;->onChanged()V

    .line 926
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$11;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->init()V

    return-void
.end method
