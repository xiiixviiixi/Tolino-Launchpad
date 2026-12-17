.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$2;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$2;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$2;->this$1:Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$500(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method
