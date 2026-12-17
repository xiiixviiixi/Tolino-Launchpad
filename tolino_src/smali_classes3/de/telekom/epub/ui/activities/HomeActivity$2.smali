.class Lde/telekom/epub/ui/activities/HomeActivity$2;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->findShopAreaViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 614
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$2;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 2

    .line 623
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$2;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2400(Lde/telekom/epub/ui/activities/HomeActivity;Z)V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 2

    .line 618
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$2;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$2400(Lde/telekom/epub/ui/activities/HomeActivity;Z)V

    return-void
.end method
