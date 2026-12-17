.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

.field final synthetic val$failure:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;->val$failure:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;->val$failure:Ljava/lang/Throwable;

    new-instance v2, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1$1;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;)V

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->hideProgressDialog()V

    return-void
.end method
