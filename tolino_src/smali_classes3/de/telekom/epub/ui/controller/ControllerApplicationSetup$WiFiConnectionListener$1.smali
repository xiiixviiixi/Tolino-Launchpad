.class Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

.field final synthetic val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$102(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Z)Z

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
