.class Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WiFiConnectionListenerInitAndLogin"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V
    .locals 0

    .line 315
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 319
    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->initializeApplication(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 325
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;-><init>(Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
