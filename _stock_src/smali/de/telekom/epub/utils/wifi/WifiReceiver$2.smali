.class Lde/telekom/epub/utils/wifi/WifiReceiver$2;
.super Ljava/lang/Object;
.source "WifiReceiver.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/wifi/WifiReceiver;->onNetworkStateChangedAction(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;


# direct methods
.method constructor <init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 253
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->access$302(Lde/telekom/epub/utils/wifi/WifiReceiver;Z)Z

    new-array p1, v0, [Ljava/lang/Object;

    const-string v0, "NETWORK_STATE_CHANGED_ACTION: hotspot login failed"

    .line 254
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 256
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    new-instance v0, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->access$200(Lde/telekom/epub/utils/wifi/WifiReceiver;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "NETWORK_STATE_CHANGED_ACTION: hotspot login successful, finishSuccessful"

    .line 261
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 262
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-static {v1, v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->access$302(Lde/telekom/epub/utils/wifi/WifiReceiver;Z)Z

    .line 263
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->access$400(Lde/telekom/epub/utils/wifi/WifiReceiver;)V

    return-void
.end method
