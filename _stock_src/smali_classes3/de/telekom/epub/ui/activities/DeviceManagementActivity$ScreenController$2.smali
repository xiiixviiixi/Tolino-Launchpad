.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->toogleProgressDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;

.field final synthetic val$showProgressDialog:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;Z)V
    .locals 0

    .line 356
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;->val$showProgressDialog:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 360
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;->val$showProgressDialog:Z

    if-eqz v0, :cond_0

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showProgressDialog(ZZ)V

    goto :goto_0

    .line 363
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->hideProgressDialog()V

    :goto_0
    return-void
.end method
