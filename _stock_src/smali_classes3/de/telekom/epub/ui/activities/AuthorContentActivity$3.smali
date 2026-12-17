.class Lde/telekom/epub/ui/activities/AuthorContentActivity$3;
.super Ljava/lang/Object;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V
    .locals 0

    .line 400
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToOuterLeftSwipeDetected()V
    .locals 1

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->isSelectionMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 405
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->finish()V

    :cond_0
    return-void
.end method
