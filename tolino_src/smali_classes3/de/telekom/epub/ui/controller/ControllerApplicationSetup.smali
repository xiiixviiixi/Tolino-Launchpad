.class public Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
.super Ljava/lang/Object;
.source "ControllerApplicationSetup.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;,
        Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;,
        Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;
    }
.end annotation


# instance fields
.field private activity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

.field private isWifiStartedForInitialization:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForInitialization:Z

    .line 121
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 122
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/activities/BaseActivity;
    .locals 0

    .line 22
    iget-object p0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Z)Z
    .locals 0

    .line 22
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForInitialization:Z

    return p1
.end method


# virtual methods
.method public executeClickAction()V
    .locals 10

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 129
    iget-object v3, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v7, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;

    const/4 v0, 0x0

    invoke-direct {v7, p0, v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$1;)V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v9}, Lde/telekom/epub/ui/activities/BaseActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method public isWifiStartedForAppSetup()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForInitialization:Z

    return v0
.end method

.method public resetWifiProcessStateForAppSetup()V
    .locals 1

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForInitialization:Z

    return-void
.end method

.method public startAppSetupWithEstablishedConnection()V
    .locals 3

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->activity:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 134
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->appInitializedListener:Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AppInitializationListener;-><init>(Lde/telekom/epub/ui/controller/ControllerApplicationSetup;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->initializeApplication(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method
