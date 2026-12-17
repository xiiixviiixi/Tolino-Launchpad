.class Lde/telekom/epub/ui/views/TxtView$2;
.super Ljava/lang/Object;
.source "TxtView.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/TxtView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/TxtView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/TxtView;)V
    .locals 0

    .line 704
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView$2;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 1

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$2;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->showNextPage()Z

    return-void
.end method

.method public onPreviousView()V
    .locals 1

    .line 712
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$2;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->showPreviousPage()Z

    return-void
.end method
