.class Lde/telekom/epub/ui/activities/BaseActivity$8$2;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

.field final synthetic val$finalException:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$8;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 1736
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->val$finalException:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1740
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    if-eqz v0, :cond_1

    .line 1741
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->val$finalException:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v0, :cond_0

    .line 1742
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->hasNetworkConnection()V

    goto :goto_0

    .line 1744
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$2;->val$finalException:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_1
    :goto_0
    return-void
.end method
