.class Lde/telekom/epub/ui/activities/HomeActivity$5;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->findLibraryAreaViews()V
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

    .line 670
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$5;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigateToLeftSwipeDetected()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$5;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->navigateBentoPage(Landroid/app/Activity;I)V

    return-void
.end method

.method public onNavigateToRightSwipeDetected()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$5;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->navigateBentoPage(Landroid/app/Activity;I)V

    return-void
.end method
