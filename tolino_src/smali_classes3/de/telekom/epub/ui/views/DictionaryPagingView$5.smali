.class Lde/telekom/epub/ui/views/DictionaryPagingView$5;
.super Landroid/database/DataSetObserver;
.source "DictionaryPagingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/DictionaryPagingView;->setListAdapter(Landroid/widget/BaseAdapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/DictionaryPagingView;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$5;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 659
    invoke-super {p0}, Landroid/database/DataSetObserver;->onChanged()V

    .line 660
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$5;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->init()V

    return-void
.end method
