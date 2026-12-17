.class Lde/telekom/epub/ui/activities/BaseActivity$7;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->sync(ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;

.field final synthetic val$includeAccountSpecificRequests:Z

.field final synthetic val$runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZLjava/lang/Runnable;)V
    .locals 0

    .line 1638
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->val$includeAccountSpecificRequests:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->val$runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 7

    .line 1642
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->val$includeAccountSpecificRequests:Z

    if-eqz v0, :cond_1

    .line 1643
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f070113

    const v1, 0x7f070113

    goto :goto_0

    :cond_0
    const v0, 0x7f020009

    const v1, 0x7f020009

    .line 1644
    :goto_0
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    const/4 v6, 0x1

    const-string v2, "Sync"

    const-string v3, "PagePlace"

    const-string/jumbo v4, "synchronizing with backend"

    invoke-static/range {v1 .. v6}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    .line 1646
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->val$runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Ljava/lang/Runnable;Z)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_1

    .line 1649
    :cond_1
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity$7;->val$runnableToRunOnUiThreadIfCalledFinished:Ljava/lang/Runnable;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Ljava/lang/Runnable;Z)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAccountLessData(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    :goto_1
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    return-void
.end method
