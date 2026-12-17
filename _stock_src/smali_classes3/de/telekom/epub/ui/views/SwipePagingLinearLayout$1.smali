.class Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;
.super Ljava/lang/Object;
.source "SwipePagingLinearLayout.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;->this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNextView()V
    .locals 1

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;->this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-static {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->access$000(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;->this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-static {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->access$000(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;->onNavigateToRightSwipeDetected()V

    :cond_0
    return-void
.end method

.method public onPreviousView()V
    .locals 1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;->this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-static {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->access$000(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;->this$0:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-static {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->access$000(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;->onNavigateToLeftSwipeDetected()V

    :cond_0
    return-void
.end method
