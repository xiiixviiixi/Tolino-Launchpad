.class Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->handleCalculatedOrientation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dialog:Landroid/app/Dialog;

.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

.field final synthetic val$newScreenOrientation:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$21;I)V
    .locals 0

    .line 2743
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    iput p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->val$newScreenOrientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killDialog()V
    .locals 1

    .line 2762
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2763
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onDialogClick()V
    .locals 4

    .line 2755
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->val$newScreenOrientation:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setRequestedOrientation(I)V

    .line 2756
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$21;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$21;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->val$newScreenOrientation:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    .line 2757
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->val$newScreenOrientation:I

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSleepscreenOrientation(I)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 2748
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$21$1;->dialog:Landroid/app/Dialog;

    .line 2749
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 2750
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
