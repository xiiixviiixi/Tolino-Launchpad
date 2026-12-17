.class Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity$8$1;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

.field final synthetic val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$8$1;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 1696
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1700
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    if-eqz v0, :cond_0

    .line 1701
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;->this$2:Lde/telekom/epub/ui/activities/BaseActivity$8$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->val$checkFinishListener:Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;->val$exception:Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_0
    return-void
.end method
