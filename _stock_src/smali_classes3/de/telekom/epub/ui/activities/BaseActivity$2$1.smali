.class Lde/telekom/epub/ui/activities/BaseActivity$2$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$2;->handleCalculatedOrientation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field rotationDialog:Landroid/app/Dialog;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

.field final synthetic val$newScreenOrientation:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$2;I)V
    .locals 0

    .line 1086
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iput p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->val$newScreenOrientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killDialog()V
    .locals 1

    .line 1114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1115
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 1116
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public onDialogClick()V
    .locals 4

    .line 1105
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 1106
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    .line 1107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    iget v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->val$newScreenOrientation:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 1108
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    iget v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->val$newScreenOrientation:I

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    .line 1109
    iget v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->val$newScreenOrientation:I

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSleepscreenOrientation(I)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 1

    .line 1091
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1093
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1094
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 1095
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    .line 1097
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    .line 1098
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->this$0:Lde/telekom/epub/ui/activities/BaseActivity$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BaseActivity$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1099
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$2$1;->rotationDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method
