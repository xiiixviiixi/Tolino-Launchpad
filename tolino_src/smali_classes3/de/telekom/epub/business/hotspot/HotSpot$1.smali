.class Lde/telekom/epub/business/hotspot/HotSpot$1;
.super Landroid/os/AsyncTask;
.source "HotSpot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/hotspot/HotSpot;->login(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

.field final synthetic this$0:Lde/telekom/epub/business/hotspot/HotSpot;

.field final synthetic val$loginServiceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/hotspot/HotSpot;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 0

    .line 280
    iput-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    iput-object p2, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->val$loginServiceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 2

    .line 287
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 288
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isHotSpotAvailable()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 289
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->joinHotSpotNetwork()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 290
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isLoggedIn()Z

    move-result p1

    if-nez p1, :cond_3

    .line 291
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 292
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v1, "not logged in to hotspot, try login"

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-static {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->access$100(Lde/telekom/epub/business/hotspot/HotSpot;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 297
    :try_start_0
    new-instance p1, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;

    invoke-direct {p1}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;-><init>()V

    invoke-virtual {p1}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;->executeCommand()Lde/telekom/epub/business/beans/BeanWifiAccessData;

    .line 298
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->this$0:Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-static {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->access$100(Lde/telekom/epub/business/hotspot/HotSpot;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 300
    :catch_0
    new-instance p1, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    goto :goto_0

    :cond_1
    move v0, p1

    :goto_0
    if-nez v0, :cond_2

    .line 306
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 307
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v1, "login not successful, leave network."

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    :cond_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x1

    .line 313
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 316
    :cond_4
    new-instance p1, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    .line 317
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 280
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/hotspot/HotSpot$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 323
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->val$loginServiceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    if-eqz v0, :cond_2

    .line 324
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 325
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->val$loginServiceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-interface {p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    goto :goto_0

    .line 327
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez p1, :cond_1

    .line 328
    new-instance p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    .line 330
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->val$loginServiceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot$1;->exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-interface {p1, v0}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 280
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/hotspot/HotSpot$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
