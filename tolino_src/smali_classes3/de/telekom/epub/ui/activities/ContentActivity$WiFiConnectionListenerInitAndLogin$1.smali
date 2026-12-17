.class Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;
.super Ljava/lang/Object;
.source "ContentActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;)V
    .locals 0

    .line 325
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 329
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->hideProgressDialog()V

    .line 331
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->access$402(Lde/telekom/epub/ui/activities/ContentActivity;Z)Z

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin$1;->this$1:Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;->this$0:Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ContentActivity;->access$900(Lde/telekom/epub/ui/activities/ContentActivity;)V

    return-void
.end method
