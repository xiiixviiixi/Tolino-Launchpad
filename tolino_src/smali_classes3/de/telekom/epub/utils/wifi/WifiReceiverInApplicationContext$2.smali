.class Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;
.super Ljava/lang/Object;
.source "WifiReceiverInApplicationContext.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onNetworkStateChangedAction(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;


# direct methods
.method constructor <init>(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 255
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$302(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Z)Z

    .line 256
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 257
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NETWORK_STATE_CANGED_ACTION: hotspot login nicht erfolgreich; leave network and finishWithFailure"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 261
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    new-instance v0, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$200(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 268
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NETWORK_STATE_CANGED_ACTION: hotspot login erfolgreich, finishSuccessful"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$302(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Z)Z

    .line 273
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;->this$0:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->access$400(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V

    return-void
.end method
