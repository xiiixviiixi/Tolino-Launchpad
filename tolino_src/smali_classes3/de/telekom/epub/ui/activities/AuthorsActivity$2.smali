.class Lde/telekom/epub/ui/activities/AuthorsActivity$2;
.super Ljava/lang/Object;
.source "AuthorsActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorsActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorsActivity;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToOuterLeftSwipeDetected()V
    .locals 3

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->isSelectionMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 351
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 352
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->startActivity(Landroid/content/Intent;)V

    .line 353
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorsActivity$2;->this$0:Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorsActivity;->finish()V

    :cond_0
    return-void
.end method
