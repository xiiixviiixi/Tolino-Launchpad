.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;
.super Ljava/lang/Object;
.source "SettingsPagingButtonsActivity.java"

# interfaces
.implements Lde/telekom/epub/rotation/OrientationChangeUiHandler$OrientationChangeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->handleCalculatedOrientation(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dialog:Landroid/app/Dialog;

.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

.field final synthetic val$newScreenOrientation:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;I)V
    .locals 0

    .line 117
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iput p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->val$newScreenOrientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killDialog()V
    .locals 1

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onDialogClick()V
    .locals 4

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->val$newScreenOrientation:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->setRequestedOrientation(I)V

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    iget v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->val$newScreenOrientation:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->handleOrientationChange(I)V

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    iget v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->val$newScreenOrientation:I

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    .line 131
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->val$newScreenOrientation:I

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSleepscreenOrientation(I)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$5$1;->dialog:Landroid/app/Dialog;

    .line 123
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
