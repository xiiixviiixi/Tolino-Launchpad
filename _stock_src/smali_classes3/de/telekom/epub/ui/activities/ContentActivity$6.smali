.class Lde/telekom/epub/ui/activities/ContentActivity$6;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ContentActivity;->initPagingView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 594
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToOuterLeftSwipeDetected()V
    .locals 3

    .line 598
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->isSelectionMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 599
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const-class v2, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 600
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->startActivity(Landroid/content/Intent;)V

    .line 601
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->finish()V

    :cond_0
    return-void
.end method
