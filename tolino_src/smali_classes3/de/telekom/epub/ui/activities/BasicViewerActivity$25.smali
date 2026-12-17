.class Lde/telekom/epub/ui/activities/BasicViewerActivity$25;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->showForwardToInternalLinkLocationButton(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$forwardLocation:Ljava/lang/String;

.field final synthetic val$pageNumber:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/lang/String;I)V
    .locals 0

    .line 3009
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$forwardLocation:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$pageNumber:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 3015
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3016
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 3017
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 3019
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$forwardLocation:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    new-array v0, v1, [Ljava/lang/Object;

    .line 3020
    iget v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$pageNumber:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "link: forward button clicked, navigating to pageNumber %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3021
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$pageNumber:I

    int-to-double v3, v1

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToPage(D)V

    goto :goto_0

    :cond_1
    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "link: forward button clicked, navigating to forwardLocation %s"

    .line 3023
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3024
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->val$forwardLocation:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    .line 3026
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$25;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$7302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Z)Z

    const/16 v0, 0x8

    .line 3027
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
