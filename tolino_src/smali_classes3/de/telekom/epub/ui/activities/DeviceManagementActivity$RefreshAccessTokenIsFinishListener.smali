.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;
.super Ljava/lang/Object;
.source "DeviceManagementActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshAccessTokenIsFinishListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 276
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v0, :cond_0

    .line 277
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;

    const-string v0, "Error by getting new access tokens for handshake!"

    invoke-direct {p1, v0}, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;-><init>(Ljava/lang/String;)V

    .line 281
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$1;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 310
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener$2;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
