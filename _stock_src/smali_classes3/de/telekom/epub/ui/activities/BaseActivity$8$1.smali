.class Lde/telekom/epub/ui/activities/BaseActivity$8$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity$8;)V
    .locals 0

    .line 1688
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 1692
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v0, :cond_0

    .line 1693
    new-instance p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    .line 1695
    :cond_0
    check-cast p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    .line 1696
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$8$1$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$8$1;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 1710
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$8$1;->this$1:Lde/telekom/epub/ui/activities/BaseActivity$8;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BaseActivity$8;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BaseActivity$8$1$2;-><init>(Lde/telekom/epub/ui/activities/BaseActivity$8$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
