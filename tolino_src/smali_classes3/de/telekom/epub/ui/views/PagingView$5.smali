.class Lde/telekom/epub/ui/views/PagingView$5;
.super Ljava/lang/Object;
.source "PagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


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

    .line 420
    iput-object p1, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 2

    .line 430
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$300(Lde/telekom/epub/ui/views/PagingView;)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 431
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$800(Lde/telekom/epub/ui/views/PagingView;)V

    goto :goto_0

    .line 433
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$1300(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    move-result-object v0

    if-nez v0, :cond_1

    .line 434
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$1400(Lde/telekom/epub/ui/views/PagingView;)V

    goto :goto_0

    .line 436
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$1300(Lde/telekom/epub/ui/views/PagingView;)Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;->onNavigateToOuterLeftSwipeDetected()V

    :goto_0
    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 1

    .line 424
    iget-object v0, p0, Lde/telekom/epub/ui/views/PagingView$5;->this$0:Lde/telekom/epub/ui/views/PagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/PagingView;->access$500(Lde/telekom/epub/ui/views/PagingView;)V

    return-void
.end method
