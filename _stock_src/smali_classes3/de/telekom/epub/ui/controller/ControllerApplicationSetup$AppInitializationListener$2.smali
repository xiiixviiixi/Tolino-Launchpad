.class Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 61
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_1

    .line 70
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 74
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->access$200(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->access$200(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;->initActivityViewsOnAppInitialized(Z)V

    goto :goto_2

    .line 72
    :cond_2
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->access$300(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)V

    goto :goto_2

    :cond_3
    :goto_1
    if-ne v0, v1, :cond_4

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->access$200(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->access$200(Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;->initActivityViewsOnAppInitialized(Z)V

    .line 69
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener$2;->this$1:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v0, v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;->this$0:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-static {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    :cond_5
    :goto_2
    return-void
.end method
