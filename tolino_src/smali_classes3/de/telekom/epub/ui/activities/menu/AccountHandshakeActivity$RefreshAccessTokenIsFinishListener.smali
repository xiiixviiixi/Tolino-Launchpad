.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RefreshAccessTokenIsFinishListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 296
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V
    .locals 0

    .line 296
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 300
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v0, :cond_0

    .line 301
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;

    const-string v0, "Error by getting new access tokens for handshake!"

    invoke-direct {p1, v0}, Lde/telekom/epub/business/exceptions/BackendHandshakeReLoginException;-><init>(Ljava/lang/String;)V

    .line 305
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 334
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
