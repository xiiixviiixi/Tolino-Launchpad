.class Lde/telekom/epub/ui/views/PagingView$3;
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

    .line 386
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$3;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 390
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$3;->this$0:Lde/telekom/epub/ui/views/PagingView;

    iget-wide v2, p1, Lde/telekom/epub/ui/views/PagingView;->disableGoToButtonTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 392
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$3;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$900(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 393
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$3;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$900(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    goto :goto_0

    .line 395
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PagingView$3;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/PagingView;->access$900(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
