.class Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;)V
    .locals 0

    .line 691
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRotationChanged(I)V
    .locals 2

    .line 694
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, p1, :cond_1

    .line 695
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 696
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mUserTurned:Z

    .line 697
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 698
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLastScreenOrientation(I)V

    .line 700
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1802(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)I

    .line 701
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setRequestedOrientation(I)V

    :cond_1
    return-void
.end method
