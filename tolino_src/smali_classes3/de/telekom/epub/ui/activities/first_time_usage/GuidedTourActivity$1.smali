.class Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;
.super Ljava/lang/Object;
.source "GuidedTourActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->initNavigationViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 397
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 1

    .line 407
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$500(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 1

    .line 401
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$300(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method
