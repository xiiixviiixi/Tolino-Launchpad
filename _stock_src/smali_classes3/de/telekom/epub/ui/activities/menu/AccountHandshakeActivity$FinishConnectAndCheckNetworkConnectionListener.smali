.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FinishConnectAndCheckNetworkConnectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 1

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$000(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->hideProgressDialog()V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
