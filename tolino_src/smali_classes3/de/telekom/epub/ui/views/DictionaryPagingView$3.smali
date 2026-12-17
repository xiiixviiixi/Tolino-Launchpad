.class Lde/telekom/epub/ui/views/DictionaryPagingView$3;
.super Ljava/lang/Object;
.source "DictionaryPagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/DictionaryPagingView$OnPagingViewInitialized;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/DictionaryPagingView;->initControlls()V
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

    .line 360
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPagingViewInitialized()V
    .locals 3

    .line 365
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$500(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v1}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$100(Lde/telekom/epub/ui/views/DictionaryPagingView;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->isFirstPage()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 367
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$600(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    .line 369
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$600(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 371
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->isLastPage()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 372
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$700(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_1

    .line 374
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$3;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$700(Lde/telekom/epub/ui/views/DictionaryPagingView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    :goto_1
    return-void
.end method
