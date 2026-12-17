.class Lde/telekom/epub/ui/activities/CollectionContentActivity$3;
.super Ljava/lang/Object;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToOuterLeftSwipeDetected()V
    .locals 1

    .line 446
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isSelectionMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 447
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity$3;->this$0:Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->access$200(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    :cond_0
    return-void
.end method
