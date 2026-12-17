.class Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$1;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->startAppSetupWithEstablishedConnection()V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
