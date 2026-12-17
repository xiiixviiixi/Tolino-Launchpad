.class Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    instance-of v0, v0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_0

    .line 46
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$102(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Z)Z

    .line 48
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
