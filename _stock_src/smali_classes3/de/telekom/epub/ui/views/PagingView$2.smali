.class Lde/telekom/epub/ui/views/PagingView$2;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 372
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 376
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$800(Lde/telekom/epub/ui/views/PagingView;)V

    .line 377
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->isFirstPage()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 378
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$700(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 380
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$600(Lde/telekom/epub/ui/views/PagingView;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 381
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$2;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lde/telekom/epub/ui/views/PagingView;->disableGoToButtonTime:J

    return-void
.end method
