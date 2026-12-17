.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectWifiAndStartUpdate"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
