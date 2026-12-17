.class Lde/telekom/epub/ui/views/PageView$8;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;)V
    .locals 0

    .line 1942
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$8;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 2

    .line 1945
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$8;->this$0:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    return-void
.end method

.method public onPreviousView()V
    .locals 2

    .line 1950
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView$8;->this$0:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    return-void
.end method
