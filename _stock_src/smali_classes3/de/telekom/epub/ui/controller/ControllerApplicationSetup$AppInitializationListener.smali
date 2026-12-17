.class Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppInitializationListener"
.end annotation


# instance fields
.field private appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

.field final synthetic this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->startAppActivationProcess()V

    return-void
.end method

.method private startAppActivationProcess()V
    .locals 4

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 88
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 89
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v3}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v3

    invoke-direct {v1, v3, v2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 90
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectLanguage(Ljava/util/Locale;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 39
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 40
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$1;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
