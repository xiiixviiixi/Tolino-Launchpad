.class Lde/telekom/epub/ui/views/PagingView$4;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$OnPagingViewInitialized;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PagingView;->initControlls()V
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

    .line 400
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPagingViewInitialized()V
    .locals 6

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$1200(Lde/telekom/epub/ui/views/PagingView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/PagingView;->access$1000(Lde/telekom/epub/ui/views/PagingView;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/PagingView;->access$300(Lde/telekom/epub/ui/views/PagingView;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/PagingView;->access$1100(Lde/telekom/epub/ui/views/PagingView;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->isFirstPage()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 406
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$700(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    .line 408
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$700(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 410
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->isLastPage()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$600(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_1

    .line 413
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$4;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$600(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setEnabled(Z)V

    :goto_1
    return-void
.end method
