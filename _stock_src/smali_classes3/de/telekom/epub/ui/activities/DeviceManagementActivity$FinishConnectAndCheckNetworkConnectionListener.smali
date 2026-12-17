.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FinishConnectAndCheckNetworkConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 51
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$000(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->hideProgressDialog()V

    .line 58
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
