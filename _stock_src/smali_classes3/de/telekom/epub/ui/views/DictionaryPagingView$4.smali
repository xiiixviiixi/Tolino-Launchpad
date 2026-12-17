.class Lde/telekom/epub/ui/views/DictionaryPagingView$4;
.super Ljava/lang/Object;
.source "DictionaryPagingView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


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

    .line 380
    iput-object p1, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$4;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 1

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$4;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$400(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 1

    .line 384
    iget-object v0, p0, Lde/telekom/epub/ui/views/DictionaryPagingView$4;->this$0:Lde/telekom/epub/ui/views/DictionaryPagingView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/DictionaryPagingView;->access$300(Lde/telekom/epub/ui/views/DictionaryPagingView;)V

    return-void
.end method
